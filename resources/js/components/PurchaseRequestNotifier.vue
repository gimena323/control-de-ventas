<script setup lang="ts">
import { Link, router } from '@inertiajs/vue3';
import {
    BellRing,
    Check,
    ExternalLink,
    Package,
    Volume2,
    VolumeX,
    X,
} from 'lucide-vue-next';
import { computed, onBeforeUnmount, onMounted, ref } from 'vue';
import { usePermissions } from '@/composables/usePermissions';
import { index as ventasIndex } from '@/routes/ventas';
import {
    cancelar as cancelarSolicitudRoute,
    confirmar as confirmarSolicitudRoute,
    pendientes,
} from '@/routes/ventas/solicitudes';

type SolicitudProducto = {
    producto_id: number | null;
    nombre: string;
    precio: number;
    cantidad: number;
    subtotal: number;
    color: string | null;
    talla: string | null;
    imagen: string | null;
};

type SolicitudPendiente = {
    id: number;
    numero: string;
    fecha: string;
    estado: string;
    total: number;
    metodo_pago: string | null;
    comprobante_pago: string | null;
    cliente: {
        id?: number | null;
        nombre?: string | null;
        email?: string | null;
        telefono?: string | null;
    };
    productos: SolicitudProducto[];
};

const { can, hasRole } = usePermissions();
const enabled = computed(() => can('pedidos.gestion') && can('ventas.ver'));
const canConfirm = computed(() => can('pedidos.gestion'));
const canCancel = computed(() => hasRole('admin') && can('pedidos.gestion'));

const visible = ref(false);
const count = ref(0);
const latestSolicitud = ref<SolicitudPendiente | null>(null);
const processingAction = ref<'confirm' | 'cancel' | null>(null);
const actionError = ref<string | null>(null);
const audioBlocked = ref(false);

const SOUND_STORAGE_KEY = 'emma:purchase-notifications-enabled';
const ALERTED_ID_KEY = 'emma:last-alerted-solicitud-id';
const DISMISSED_ID_KEY = 'emma:last-dismissed-solicitud-id';

function readSoundPreference(): boolean {
    if (typeof window === 'undefined') {
        return true;
    }

    try {
        return window.localStorage.getItem(SOUND_STORAGE_KEY) !== 'false';
    } catch {
        return true;
    }
}

function readSessionNumber(key: string): number {
    if (typeof window === 'undefined') {
        return 0;
    }

    try {
        const raw = window.sessionStorage.getItem(key);
        const parsed = raw ? Number.parseInt(raw, 10) : 0;

        return Number.isNaN(parsed) ? 0 : parsed;
    } catch {
        return 0;
    }
}

function writeSessionNumber(key: string, value: number): void {
    if (typeof window === 'undefined') {
        return;
    }

    try {
        window.sessionStorage.setItem(key, String(value));
    } catch {
        // Ignore storage errors (private mode, quota, etc.).
    }
}

const soundEnabled = ref(true);

function persistSoundPreference(value: boolean): void {
    if (typeof window === 'undefined') {
        return;
    }

    try {
        window.localStorage.setItem(SOUND_STORAGE_KEY, String(value));
    } catch {
        // Ignore storage errors (private mode, quota, etc.).
    }
}

const POLL_INTERVAL_MS = 2000;
let pollTimer: number | null = null;
let lastSeenId: number | null = null;
let lastSeenCount: number | null = null;
let audioContext: AudioContext | null = null;
let isPolling = false;
let fallbackAudioUrl: string | null = null;

function createChimeWavDataUrl(): string {
    if (fallbackAudioUrl) {
        return fallbackAudioUrl;
    }

    const sampleRate = 22050;
    const durationSec = 0.55;
    const totalSamples = Math.floor(sampleRate * durationSec);
    const buffer = new ArrayBuffer(44 + totalSamples * 2);
    const view = new DataView(buffer);

    const writeStr = (offset: number, value: string): void => {
        for (let i = 0; i < value.length; i++) {
            view.setUint8(offset + i, value.charCodeAt(i));
        }
    };

    writeStr(0, 'RIFF');
    view.setUint32(4, 36 + totalSamples * 2, true);
    writeStr(8, 'WAVE');
    writeStr(12, 'fmt ');
    view.setUint32(16, 16, true);
    view.setUint16(20, 1, true);
    view.setUint16(22, 1, true);
    view.setUint32(24, sampleRate, true);
    view.setUint32(28, sampleRate * 2, true);
    view.setUint16(32, 2, true);
    view.setUint16(34, 16, true);
    writeStr(36, 'data');
    view.setUint32(40, totalSamples * 2, true);

    const notes = [
        { freq: 880, start: 0, end: 0.17 },
        { freq: 1174.66, start: 0.16, end: 0.34 },
        { freq: 1318.51, start: 0.32, end: 0.54 },
    ];

    for (let i = 0; i < totalSamples; i++) {
        const t = i / sampleRate;
        let sample = 0;

        for (const note of notes) {
            if (t >= note.start && t <= note.end) {
                const progress = (t - note.start) / (note.end - note.start);
                const env = Math.sin(Math.PI * progress);
                sample += Math.sin(2 * Math.PI * note.freq * t) * env * 0.35;
            }
        }

        const clamped = Math.max(-1, Math.min(1, sample));
        view.setInt16(44 + i * 2, Math.floor(clamped * 32767), true);
    }

    const bytes = new Uint8Array(buffer);
    let binary = '';

    for (let i = 0; i < bytes.byteLength; i++) {
        binary += String.fromCharCode(bytes[i]);
    }

    fallbackAudioUrl = `data:audio/wav;base64,${window.btoa(binary)}`;

    return fallbackAudioUrl;
}

function getOrCreateAudioContext(): AudioContext | null {
    if (typeof window === 'undefined') {
        return null;
    }

    if (!audioContext) {
        const AudioContextClass =
            window.AudioContext ??
            (
                window as Window & {
                    webkitAudioContext?: typeof AudioContext;
                }
            ).webkitAudioContext;

        if (!AudioContextClass) {
            return null;
        }

        audioContext = new AudioContextClass();
    }

    return audioContext;
}

async function unlockAudio(): Promise<void> {
    const ctx = getOrCreateAudioContext();

    if (!ctx) {
        return;
    }

    if (ctx.state === 'suspended') {
        try {
            await ctx.resume();
            audioBlocked.value = false;
        } catch {
            // Browser requires a user gesture before resuming audio.
        }
    } else {
        audioBlocked.value = false;
    }
}

async function playNotificationSound(): Promise<void> {
    if (!soundEnabled.value || typeof window === 'undefined') {
        return;
    }

    const ctx = getOrCreateAudioContext();

    if (ctx) {
        if (ctx.state === 'suspended') {
            try {
                await ctx.resume();
            } catch {
                // Handled below via fallback / blocked indicator.
            }
        }

        if (ctx.state === 'running') {
            audioBlocked.value = false;
            const start = ctx.currentTime + 0.01;

            [880, 1174.66, 1318.51].forEach((frequency, index) => {
                const oscillator = ctx.createOscillator();
                const gain = ctx.createGain();
                const offset = index * 0.16;

                oscillator.type = 'sine';
                oscillator.frequency.value = frequency;
                gain.gain.setValueAtTime(0.0001, start + offset);
                gain.gain.exponentialRampToValueAtTime(0.32, start + offset + 0.02);
                gain.gain.exponentialRampToValueAtTime(
                    0.0001,
                    start + offset + 0.18,
                );

                oscillator.connect(gain);
                gain.connect(ctx.destination);
                oscillator.start(start + offset);
                oscillator.stop(start + offset + 0.19);
            });

            return;
        }
    }

    try {
        const audio = new Audio(createChimeWavDataUrl());
        audio.volume = 0.8;
        await audio.play();
        audioBlocked.value = false;
    } catch {
        audioBlocked.value = true;
    }
}

function toggleSound(): void {
    soundEnabled.value = !soundEnabled.value;
    persistSoundPreference(soundEnabled.value);

    if (soundEnabled.value) {
        void playNotificationSound();
    }
}

function resolveComprobanteUrl(ruta: string | null): string {
    if (!ruta) {
        return '';
    }

    if (/^https?:\/\//i.test(ruta) || ruta.startsWith('/')) {
        return ruta;
    }

    return `/storage/${ruta.replace(/^\/+/, '')}`;
}

function formatCurrency(value: number): string {
    return new Intl.NumberFormat('es-BO', {
        style: 'currency',
        currency: 'BOB',
        minimumFractionDigits: 2,
    }).format(value);
}

function isPdfComprobante(ruta: string | null): boolean {
    return Boolean(ruta && ruta.toLowerCase().endsWith('.pdf'));
}

function visibleProducts(solicitud: SolicitudPendiente): SolicitudProducto[] {
    return (solicitud.productos ?? []).slice(0, 3);
}

function syncVentasPageIfActive(): void {
    if (typeof window === 'undefined') {
        return;
    }

    if (window.location.pathname.startsWith('/ventas')) {
        router.reload({ only: ['solicitudes', 'ventas', 'productos'] });
    }
}

function dismissNotification(): void {
    if (latestSolicitud.value) {
        writeSessionNumber(DISMISSED_ID_KEY, latestSolicitud.value.id);
    }

    visible.value = false;
}

function confirmLatestSolicitud(): void {
    if (!latestSolicitud.value || processingAction.value) {
        return;
    }

    const solicitudId = latestSolicitud.value.id;
    actionError.value = null;
    processingAction.value = 'confirm';

    router.post(
        confirmarSolicitudRoute(solicitudId).url,
        {},
        {
            preserveScroll: true,
            onSuccess: () => {
                void pollPendingRequests(true);
                syncVentasPageIfActive();
            },
            onError: (errors) => {
                actionError.value =
                    errors.solicitud ??
                    'No se pudo confirmar la solicitud de compra.';
            },
            onFinish: () => {
                processingAction.value = null;
            },
        },
    );
}

function cancelLatestSolicitud(): void {
    if (!latestSolicitud.value || processingAction.value) {
        return;
    }

    const solicitudId = latestSolicitud.value.id;
    actionError.value = null;
    processingAction.value = 'cancel';

    router.post(
        cancelarSolicitudRoute(solicitudId).url,
        {},
        {
            preserveScroll: true,
            onSuccess: () => {
                void pollPendingRequests(true);
                syncVentasPageIfActive();
            },
            onError: (errors) => {
                actionError.value =
                    errors.solicitud ??
                    'No se pudo cancelar la solicitud de compra.';
            },
            onFinish: () => {
                processingAction.value = null;
            },
        },
    );
}

function stopPolling(): void {
    if (pollTimer !== null) {
        window.clearInterval(pollTimer);
        pollTimer = null;
    }
}

async function pollPendingRequests(forceSync = false): Promise<void> {
    if (isPolling && !forceSync) {
        return;
    }

    isPolling = true;

    try {
        const response = await fetch(pendientes.url(), {
            headers: { Accept: 'application/json' },
            credentials: 'same-origin',
        });

        if (response.status === 401 || response.status === 403) {
            stopPolling();

            return;
        }

        if (!response.ok) {
            return;
        }

        const data = (await response.json()) as {
            count: number;
            latest_id: number;
            latest?: SolicitudPendiente | null;
            solicitudes?: SolicitudPendiente[];
        };

        const previousLatestId = lastSeenId;
        const previousCount = lastSeenCount;

        count.value = data.count;
        latestSolicitud.value = data.latest ?? data.solicitudes?.[0] ?? null;
        lastSeenId = data.latest_id;
        lastSeenCount = data.count;

        if (data.count === 0) {
            visible.value = false;
            actionError.value = null;
            writeSessionNumber(ALERTED_ID_KEY, 0);
            writeSessionNumber(DISMISSED_ID_KEY, 0);

            if (
                previousCount !== null &&
                previousCount > 0 &&
                window.location.pathname.startsWith('/ventas')
            ) {
                router.reload({ only: ['solicitudes', 'ventas', 'productos'] });
            }

            return;
        }

        const alertedId = readSessionNumber(ALERTED_ID_KEY);
        const dismissedId = readSessionNumber(DISMISSED_ID_KEY);
        const isBrandNewArrival =
            previousLatestId !== null && data.latest_id > previousLatestId;
        const isUnalertedPending = data.latest_id > alertedId;

        if (isBrandNewArrival || isUnalertedPending) {
            writeSessionNumber(ALERTED_ID_KEY, data.latest_id);
            visible.value = true;
            actionError.value = null;
            void playNotificationSound();

            if (isBrandNewArrival) {
                syncVentasPageIfActive();
            }

            return;
        }

        if (data.latest_id > dismissedId) {
            visible.value = true;
        }

        if (
            previousCount !== null &&
            previousCount !== data.count &&
            window.location.pathname.startsWith('/ventas')
        ) {
            router.reload({ only: ['solicitudes'] });
        }
    } catch {
        // Silently ignore polling failures; the next poll will retry.
    } finally {
        isPolling = false;
    }
}

function pollWhenVisible(): void {
    if (document.visibilityState === 'visible') {
        void pollPendingRequests();
    }
}

onMounted(() => {
    if (!enabled.value) {
        return;
    }

    soundEnabled.value = readSoundPreference();

    document.addEventListener('pointerdown', unlockAudio);
    document.addEventListener('click', unlockAudio);
    document.addEventListener('keydown', unlockAudio);
    document.addEventListener('touchstart', unlockAudio);
    document.addEventListener('visibilitychange', pollWhenVisible);

    void pollPendingRequests();

    pollTimer = window.setInterval(() => {
        void pollPendingRequests();
    }, POLL_INTERVAL_MS);
});

onBeforeUnmount(() => {
    stopPolling();

    document.removeEventListener('pointerdown', unlockAudio);
    document.removeEventListener('click', unlockAudio);
    document.removeEventListener('keydown', unlockAudio);
    document.removeEventListener('touchstart', unlockAudio);
    document.removeEventListener('visibilitychange', pollWhenVisible);

    if (audioContext) {
        void audioContext.close();
        audioContext = null;
    }
});
</script>

<template>
    <Transition
        enter-active-class="transition duration-300 ease-out"
        enter-from-class="translate-y-4 opacity-0"
        enter-to-class="translate-y-0 opacity-100"
        leave-active-class="transition duration-200 ease-in"
        leave-from-class="opacity-100"
        leave-to-class="opacity-0"
    >
        <div
            v-if="visible && latestSolicitud"
            class="fixed right-4 bottom-4 z-[100] w-[min(94vw,25rem)] overflow-hidden rounded-2xl border border-amber-200 bg-white shadow-2xl shadow-amber-200/70"
        >
            <div
                class="flex items-start gap-3 bg-gradient-to-r from-amber-500 to-orange-500 px-4 py-3 text-white"
            >
                <div
                    class="flex h-9 w-9 shrink-0 animate-pulse items-center justify-center rounded-full bg-white/20"
                >
                    <BellRing class="h-5 w-5" />
                </div>
                <div class="min-w-0 flex-1">
                    <p class="text-sm font-bold">Nueva solicitud de compra</p>
                    <p class="text-xs text-white/95">
                        {{
                            count === 1
                                ? 'Hay 1 solicitud pendiente de confirmar.'
                                : `Hay ${count} solicitudes pendientes de confirmar.`
                        }}
                    </p>
                </div>
                <button
                    type="button"
                    class="rounded-full p-1 transition-colors hover:bg-white/20"
                    :aria-label="
                        soundEnabled ? 'Desactivar sonido' : 'Activar sonido'
                    "
                    :title="
                        soundEnabled ? 'Desactivar sonido' : 'Activar sonido'
                    "
                    @click="toggleSound"
                >
                    <Volume2 v-if="soundEnabled" class="h-4 w-4" />
                    <VolumeX v-else class="h-4 w-4" />
                </button>
                <button
                    type="button"
                    class="rounded-full p-1 transition-colors hover:bg-white/20"
                    aria-label="Cerrar notificación"
                    @click="dismissNotification"
                >
                    <X class="h-4 w-4" />
                </button>
            </div>

            <div class="space-y-2.5 px-4 py-3">
                <button
                    v-if="audioBlocked && soundEnabled"
                    type="button"
                    class="flex w-full items-center justify-center gap-1.5 rounded-lg border border-amber-200 bg-amber-50 px-2.5 py-1.5 text-xs font-semibold text-amber-800 transition-colors hover:bg-amber-100"
                    @click="playNotificationSound"
                >
                    <Volume2 class="h-3.5 w-3.5" />
                    Toca aquí para escuchar y activar el sonido
                </button>

                <div class="flex items-start justify-between gap-2 text-xs">
                    <div class="min-w-0">
                        <p class="font-bold text-slate-900">
                            {{ latestSolicitud.cliente?.nombre ?? 'Cliente' }}
                        </p>
                        <p class="text-[11px] text-slate-500">
                            {{ latestSolicitud.numero }} ·
                            {{ latestSolicitud.metodo_pago ?? 'Pedido web' }}
                        </p>
                    </div>
                    <span
                        class="shrink-0 rounded-full bg-amber-100 px-2 py-0.5 text-xs font-bold text-amber-900"
                    >
                        {{ formatCurrency(latestSolicitud.total) }}
                    </span>
                </div>

                <div class="space-y-1.5">
                    <div
                        v-for="(producto, index) in visibleProducts(
                            latestSolicitud,
                        )"
                        :key="`${latestSolicitud.id}-${index}`"
                        class="flex items-center gap-2.5 rounded-xl border border-amber-100 bg-amber-50/50 p-1.5"
                    >
                        <div
                            class="h-10 w-10 shrink-0 overflow-hidden rounded-lg border border-amber-200/70 bg-white"
                        >
                            <img
                                v-if="producto.imagen"
                                :src="resolveComprobanteUrl(producto.imagen)"
                                :alt="producto.nombre"
                                class="h-full w-full object-cover"
                            />
                            <div
                                v-else
                                class="flex h-full w-full items-center justify-center text-amber-400"
                            >
                                <Package class="h-4 w-4" />
                            </div>
                        </div>
                        <div class="min-w-0 flex-1">
                            <p
                                class="truncate text-xs font-semibold text-slate-800"
                            >
                                {{ producto.nombre }}
                            </p>
                            <p class="text-[11px] text-slate-600">
                                Cant: {{ producto.cantidad }}
                                <span v-if="producto.talla">
                                    · Talla: {{ producto.talla }}
                                </span>
                                <span v-if="producto.color">
                                    · Color: {{ producto.color }}
                                </span>
                            </p>
                        </div>
                    </div>
                    <p
                        v-if="(latestSolicitud.productos?.length ?? 0) > 3"
                        class="text-[11px] font-medium text-amber-700"
                    >
                        +{{ latestSolicitud.productos.length - 3 }} prenda(s)
                        más
                    </p>
                </div>

                <div v-if="latestSolicitud.comprobante_pago">
                    <a
                        :href="
                            resolveComprobanteUrl(
                                latestSolicitud.comprobante_pago,
                            )
                        "
                        target="_blank"
                        rel="noopener noreferrer"
                        class="inline-flex items-center gap-2 rounded-lg border border-emerald-200 bg-emerald-50 px-2.5 py-1.5 text-[11px] font-semibold text-emerald-700 transition-colors hover:bg-emerald-100"
                    >
                        <img
                            v-if="
                                !isPdfComprobante(
                                    latestSolicitud.comprobante_pago,
                                )
                            "
                            :src="
                                resolveComprobanteUrl(
                                    latestSolicitud.comprobante_pago,
                                )
                            "
                            alt="Comprobante de pago"
                            class="h-7 w-7 rounded object-cover"
                        />
                        <ExternalLink v-else class="h-3.5 w-3.5" />
                        Ver comprobante de pago
                    </a>
                </div>

                <p
                    v-if="actionError"
                    class="rounded-lg border border-red-200 bg-red-50 px-2.5 py-1.5 text-xs font-medium text-red-700"
                >
                    {{ actionError }}
                </p>

                <div
                    class="flex flex-wrap items-center justify-between gap-2 border-t border-slate-100 pt-2.5"
                >
                    <div
                        v-if="canConfirm || canCancel"
                        class="flex items-center gap-2"
                    >
                        <button
                            v-if="canConfirm"
                            type="button"
                            :disabled="processingAction !== null"
                            class="inline-flex items-center gap-1 rounded-lg bg-emerald-600 px-3 py-1.5 text-xs font-semibold text-white transition-colors hover:bg-emerald-700 disabled:cursor-not-allowed disabled:opacity-60"
                            @click="confirmLatestSolicitud"
                        >
                            <Check class="h-3.5 w-3.5" />
                            {{
                                processingAction === 'confirm'
                                    ? 'Confirmando...'
                                    : 'Confirmar'
                            }}
                        </button>
                        <button
                            v-if="canCancel"
                            type="button"
                            :disabled="processingAction !== null"
                            class="inline-flex items-center gap-1 rounded-lg border border-red-200 bg-white px-3 py-1.5 text-xs font-semibold text-red-600 transition-colors hover:bg-red-50 disabled:cursor-not-allowed disabled:opacity-60"
                            @click="cancelLatestSolicitud"
                        >
                            <X class="h-3.5 w-3.5" />
                            {{
                                processingAction === 'cancel'
                                    ? 'Cancelando...'
                                    : 'Cancelar'
                            }}
                        </button>
                    </div>

                    <Link
                        :href="ventasIndex().url"
                        class="ml-auto inline-flex shrink-0 items-center rounded-lg bg-slate-900 px-3 py-1.5 text-xs font-semibold text-white transition-colors hover:bg-slate-700"
                    >
                        Ver en Ventas
                    </Link>
                </div>
            </div>
        </div>
    </Transition>
</template>
