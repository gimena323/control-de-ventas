<script setup lang="ts">
import { Head, router } from '@inertiajs/vue3';
import { Eye, Package2, Search } from 'lucide-vue-next';
import { ref, watch } from 'vue';
import ManagementHero from '@/components/ManagementHero.vue';
import { Badge } from '@/components/ui/badge';
import { Button } from '@/components/ui/button';
import {
    Dialog,
    DialogClose,
    DialogContent,
    DialogDescription,
    DialogFooter,
    DialogHeader,
    DialogTitle,
} from '@/components/ui/dialog';
import { Input } from '@/components/ui/input';
import { usePermissions } from '@/composables/usePermissions';
import { index } from '@/routes/inventario';
import { update as updateDisponibilidad } from '@/routes/inventario/disponibilidad';
import { todos as todosLosMovimientos } from '@/routes/inventario/movimientos';
import type { Inventario, InventarioMovimiento } from '@/types';

type Filters = {
    search?: string;
};

const props = defineProps<{
    inventario: Inventario[];
    filters: Filters;
}>();

const { can } = usePermissions();

defineOptions({
    layout: {
        breadcrumbs: [{ title: 'Inventario de Ropa', href: index() }],
    },
});

const currentFilters = ref<Filters>({ ...props.filters });
const movimientosDialogOpen = ref(false);
const movimientosList = ref<InventarioMovimiento[]>([]);
const loadingMovimientos = ref(false);
let filterTimer: ReturnType<typeof setTimeout> | undefined;

watch(
    currentFilters,
    (filters) => {
        clearTimeout(filterTimer);
        filterTimer = setTimeout(() => {
            router.get(index().url, compactFilters(filters), {
                preserveState: true,
                preserveScroll: true,
                replace: true,
            });
        }, 350);
    },
    { deep: true },
);

function compactFilters(filters: Filters): Record<string, string> {
    return Object.fromEntries(
        Object.entries(filters).filter(
            ([, value]) =>
                value !== undefined && value !== '' && value !== 'todos',
        ),
    ) as Record<string, string>;
}

function toggleDisponibleItem(item: Inventario): void {
    router.patch(
        updateDisponibilidad(item.id).url,
        { disponible: !item.disponible },
        { preserveScroll: true },
    );
}

async function openTodosLosMovimientos(): Promise<void> {
    movimientosDialogOpen.value = true;
    loadingMovimientos.value = true;
    movimientosList.value = [];

    try {
        const response = await fetch(todosLosMovimientos().url, {
            headers: { Accept: 'application/json' },
        });
        const data = await response.json();
        movimientosList.value = data.movimientos ?? [];
    } finally {
        loadingMovimientos.value = false;
    }
}

function imageUrl(image: string | null | undefined): string | null {
    if (!image) {
        return null;
    }

    return image.startsWith('http') ? image : `/storage/${image}`;
}

function productSizes(item: Inventario): string[] {
    const sizes = new Set<string>();

    item.producto?.variantes?.forEach((variant) => {
        const sizeName = variant.talla?.nombre;

        if (sizeName) {
            sizes.add(sizeName);
        }
    });

    if (sizes.size === 0 && item.producto?.talla?.nombre) {
        sizes.add(item.producto.talla.nombre);
    }

    return Array.from(sizes).sort((first, second) => {
        const order = ['XS', 'S', 'M', 'L', 'XL', 'XXL', 'Talla Única'];
        const firstPosition = order.indexOf(first);
        const secondPosition = order.indexOf(second);

        if (firstPosition === -1 || secondPosition === -1) {
            return first.localeCompare(second, 'es');
        }

        return firstPosition - secondPosition;
    });
}

function sizeStock(item: Inventario, sizeName: string): number {
    const normalizedSize = sizeName.trim().toLocaleLowerCase('es');
    const matchingVariants = (item.producto?.variantes ?? []).filter(
        (variant) =>
            variant.talla?.nombre?.trim().toLocaleLowerCase('es') ===
            normalizedSize,
    );

    if (matchingVariants.length > 0) {
        return matchingVariants.reduce(
            (total, variant) => total + Number(variant.stock ?? 0),
            0,
        );
    }

    const fallbackSize = item.producto?.talla?.nombre
        ?.trim()
        .toLocaleLowerCase('es');

    return fallbackSize === normalizedSize ? item.stock_actual : 0;
}
</script>

<template>
    <Head title="Inventario de Ropa" />

    <div
        class="flex h-full flex-1 flex-col gap-5 rounded-xl bg-gradient-to-br from-violet-100 via-fuchsia-50 to-pink-100 px-4 pt-4 pb-3"
    >
        <ManagementHero
            title="Inventario de Ropa"
            description="Control automático de existencias, entradas por compras y salidas por ventas."
        >
            <template #icon><Package2 class="h-7 w-7" /></template>
            <div class="flex flex-wrap items-center gap-2">
                <Button
                    class="border border-amber-300 bg-white/95 font-semibold text-amber-800 shadow-md hover:bg-white"
                    :disabled="inventario.length === 0"
                    @click="openTodosLosMovimientos"
                >
                    <Eye class="mr-2 h-4 w-4" />
                    Ver movimientos
                </Button>
            </div>
        </ManagementHero>

        <div
            class="rounded-xl border border-fuchsia-200 bg-gradient-to-r from-pink-100/95 via-fuchsia-50 to-violet-100/95 p-4 shadow-md"
        >
            <div class="relative max-w-2xl">
                <Search
                    class="absolute top-1/2 left-3 h-4 w-4 -translate-y-1/2 text-muted-foreground"
                />
                <Input
                    v-model="currentFilters.search"
                    placeholder="Buscar producto..."
                    class="pl-10"
                />
            </div>
        </div>

        <div
            class="overflow-x-auto rounded-xl border border-fuchsia-200 bg-gradient-to-br from-pink-100/95 via-fuchsia-50/95 to-violet-100/95 shadow-md"
        >
            <table class="w-full min-w-[1180px] text-sm">
                <thead>
                    <tr class="border-b border-fuchsia-200 bg-white/80 text-left text-slate-700">
                        <th class="px-4 py-3 font-semibold text-slate-700">Imagen</th>
                        <th class="px-4 py-3 font-semibold text-slate-700">Producto</th>
                        <th class="px-4 py-3 font-semibold text-slate-700">Categoría</th>
                        <th class="px-4 py-3 font-semibold text-slate-700">Marca</th>
                        <th class="px-4 py-3 font-semibold text-slate-700">Género</th>
                        <th class="px-4 py-3 font-semibold text-slate-700">Talla</th>
                        <th class="px-4 py-3 text-center font-semibold text-slate-700">Stock</th>
                        <th class="px-4 py-3 font-semibold text-slate-700">Color</th>
                        <th class="px-4 py-3 text-center font-semibold text-slate-700">
                            Entradas
                        </th>
                        <th class="px-4 py-3 text-center font-semibold text-slate-700">
                            Salidas
                        </th>
                        <th class="px-4 py-3 text-center font-semibold text-slate-700">
                            Stock total
                        </th>
                        <th class="px-4 py-3 text-center font-semibold text-slate-700">
                            Estado
                        </th>
                    </tr>
                </thead>
                <tbody>
                    <tr
                        v-for="item in inventario"
                        :key="item.id"
                        class="border-b border-fuchsia-100 transition-colors last:border-0 odd:bg-white/85 even:bg-pink-50/60 hover:bg-fuchsia-100/70"
                    >
                        <td class="px-4 py-3">
                            <div
                                class="flex h-11 w-11 items-center justify-center overflow-hidden rounded-lg bg-muted"
                            >
                                <img
                                    v-if="imageUrl(item.producto?.imagen)"
                                    :src="
                                        imageUrl(item.producto?.imagen) ??
                                        undefined
                                    "
                                    :alt="item.producto?.nombre"
                                    class="h-full w-full object-cover"
                                />
                                <Package2
                                    v-else
                                    class="h-5 w-5 text-muted-foreground"
                                />
                            </div>
                        </td>
                        <td class="max-w-48 px-4 py-3 text-sm font-medium text-slate-800">
                            {{ item.producto?.nombre ?? '—' }}
                        </td>
                        <td class="px-4 py-3">
                            <Badge class="border border-fuchsia-200/80 bg-fuchsia-100/80 px-2.5 py-0.5 text-xs font-medium text-fuchsia-800 shadow-none">
                                {{ item.producto?.categoria?.nombre ?? '—' }}
                            </Badge>
                        </td>
                        <td class="px-4 py-3 text-sm font-normal text-slate-700">
                            {{ item.producto?.marca?.nombre ?? '—' }}
                        </td>
                        <td class="px-4 py-3">
                            <Badge class="border border-slate-200 bg-white px-2.5 py-0.5 text-xs font-medium text-slate-700 shadow-none">
                                {{
                                    item.producto?.genero === 'femenino'
                                        ? 'Femenino'
                                        : item.producto?.genero === 'masculino'
                                          ? 'Masculino'
                                          : (item.producto?.genero ?? '—')
                                }}
                            </Badge>
                        </td>
                        <td class="px-4 py-3">
                            <div
                                v-if="productSizes(item).length"
                                class="flex flex-col items-start gap-1.5"
                            >
                                <Badge
                                    v-for="size in productSizes(item)"
                                    :key="size"
                                    class="min-w-9 justify-center border border-fuchsia-200/80 bg-fuchsia-100/80 px-2 py-0.5 whitespace-nowrap text-xs font-medium text-fuchsia-800 shadow-none"
                                >
                                    {{ size }}
                                </Badge>
                            </div>
                            <span v-else class="text-slate-500">—</span>
                        </td>
                        <td class="px-4 py-3">
                            <div
                                v-if="productSizes(item).length"
                                class="flex flex-col items-center gap-1.5"
                            >
                                <Badge
                                    v-for="size in productSizes(item)"
                                    :key="size"
                                    class="min-w-9 justify-center border border-violet-200 bg-violet-100/80 px-2 py-0.5 whitespace-nowrap text-xs font-semibold text-violet-900 shadow-none"
                                >
                                    {{ sizeStock(item, size) }}
                                </Badge>
                            </div>
                            <span v-else class="text-slate-500">—</span>
                        </td>
                        <td class="px-4 py-3">
                            <div
                                v-if="item.producto?.color"
                                class="flex items-center gap-2"
                            >
                                <span
                                    class="h-4 w-4 rounded-full border border-slate-300 shadow-sm"
                                    :style="{
                                        backgroundColor:
                                            item.producto.color.codigo_hex,
                                    }"
                                />
                                <span class="text-sm font-normal text-slate-700">{{ item.producto.color.nombre }}</span>
                            </div>
                            <span v-else class="text-slate-500">—</span>
                        </td>
                        <td
                            class="px-4 py-3 text-center font-mono text-base font-semibold text-emerald-700"
                        >
                            {{ item.total_entradas }}
                        </td>
                        <td
                            class="px-4 py-3 text-center font-mono text-base font-semibold text-rose-700"
                        >
                            {{ item.total_salidas }}
                        </td>
                        <td
                            class="px-4 py-3 text-center font-mono text-base font-semibold text-slate-800"
                        >
                            {{ item.stock_actual }}
                        </td>
                        <td class="px-4 py-3 text-center">
                            <button
                                v-if="
                                    can('inventario.gestion') &&
                                    item.stock_actual > 0
                                "
                                type="button"
                                class="inline-flex cursor-pointer items-center gap-1.5 rounded-full border px-3 py-1 text-xs font-medium transition-colors shadow-sm"
                                :class="
                                    item.disponible
                                        ? 'border-emerald-200 bg-emerald-100/80 text-emerald-800 hover:bg-emerald-200/80'
                                        : 'border-rose-200 bg-rose-100/80 text-rose-800 hover:bg-rose-200/80'
                                "
                                @click="toggleDisponibleItem(item)"
                            >
                                {{
                                    item.disponible
                                        ? '✅ Disponible'
                                        : '❌ No disponible'
                                }}
                            </button>
                            <span
                                v-else
                                class="inline-flex rounded-full border px-3 py-1 text-xs font-medium shadow-sm"
                                :class="
                                    item.stock_actual > 0 && item.disponible
                                        ? 'border-emerald-200 bg-emerald-100/80 text-emerald-800'
                                        : 'border-rose-200 bg-rose-100/80 text-rose-800'
                                "
                            >
                                {{
                                    item.stock_actual > 0 && item.disponible
                                        ? '✅ Disponible'
                                        : '❌ No disponible'
                                }}
                            </span>
                        </td>
                    </tr>
                    <tr v-if="inventario.length === 0">
                        <td
                            colspan="12"
                            class="py-12 text-center text-muted-foreground"
                        >
                            <Package2 class="mx-auto mb-2 h-9 w-9 opacity-40" />
                            No se encontraron productos con estos filtros.
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>

    <Dialog v-model:open="movimientosDialogOpen">
        <DialogContent class="sm:max-w-3xl">
            <DialogHeader>
                <DialogTitle>Movimientos de Inventario</DialogTitle>
                <DialogDescription>
                    Entradas y salidas registradas en el inventario.
                </DialogDescription>
            </DialogHeader>
            <div class="max-h-[28rem] overflow-auto py-3">
                <p
                    v-if="loadingMovimientos"
                    class="py-10 text-center text-sm text-muted-foreground"
                >
                    Cargando movimientos...
                </p>
                <div
                    v-else-if="movimientosList.length === 0"
                    class="py-10 text-center text-sm text-muted-foreground"
                >
                    <Package2 class="mx-auto mb-2 h-8 w-8 opacity-40" />
                    No hay movimientos registrados.
                </div>
                <table v-else class="w-full text-sm">
                    <thead>
                        <tr class="border-b bg-muted/50 text-left">
                            <th class="px-3 py-2">Fecha</th>
                            <th class="px-3 py-2">Producto</th>
                            <th class="px-3 py-2">Tipo</th>
                            <th class="px-3 py-2">Cantidad</th>
                            <th class="px-3 py-2">Origen</th>
                            <th class="px-3 py-2">Detalle</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr
                            v-for="movement in movimientosList"
                            :key="movement.id"
                            class="border-b last:border-0"
                        >
                            <td class="px-3 py-2 whitespace-nowrap">
                                {{ movement.created_at }}
                            </td>
                            <td class="px-3 py-2 font-medium">
                                {{ movement.producto }}
                            </td>
                            <td class="px-3 py-2">
                                <Badge
                                    :variant="
                                        movement.tipo === 'entrada'
                                            ? 'secondary'
                                            : 'outline'
                                    "
                                    >{{
                                        movement.tipo === 'entrada'
                                            ? 'Entrada'
                                            : 'Salida'
                                    }}</Badge
                                >
                            </td>
                            <td
                                class="px-3 py-2 font-mono font-bold"
                                :class="
                                    movement.tipo === 'entrada'
                                        ? 'text-emerald-600'
                                        : 'text-red-600'
                                "
                            >
                                {{ movement.tipo === 'entrada' ? '+' : '-'
                                }}{{ movement.cantidad }}
                            </td>
                            <td class="px-3 py-2">{{ movement.origen }}</td>
                            <td class="px-3 py-2 text-muted-foreground">
                                {{ movement.motivo ?? '—' }}
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
            <DialogFooter
                ><DialogClose as-child
                    ><Button variant="outline">Cerrar</Button></DialogClose
                ></DialogFooter
            >
        </DialogContent>
    </Dialog>
</template>
