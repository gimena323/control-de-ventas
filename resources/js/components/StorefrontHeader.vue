<script setup lang="ts">
import { Link, router, usePage } from '@inertiajs/vue3';
import {
    Search,
    ShoppingBag,
    MapPin,
    MessageCircle,
    Menu,
    Home,
    LayoutGrid,
    Phone,
    UserRound,
    LogOut,
    X,
} from 'lucide-vue-next';
import { computed, ref, watch } from 'vue';
import { useCart } from '@/composables/useCart';
import { usePermissions } from '@/composables/usePermissions';
import {
    principal,
    catalogo,
    login,
    logout,
    dashboard,
    carrito,
    perfil,
} from '@/routes';

const props = withDefaults(defineProps<{ initialSearch?: string }>(), {
    initialSearch: '',
});

const search = ref(props.initialSearch);
const mobileMenuOpen = ref(false);
const page = usePage();
const { hasRole } = usePermissions();
const { totalItems } = useCart();

const esCliente = computed(
    () => Boolean(page.props.auth?.user) && hasRole('cliente'),
);

watch(
    () => props.initialSearch,
    (value) => {
        search.value = value;
    },
);

function searchProducts() {
    router.get(catalogo().url, { search: search.value });
}

function goToContact() {
    mobileMenuOpen.value = false;
    const footer = document.getElementById('contacto');

    if (footer) {
        footer.scrollIntoView({ behavior: 'smooth' });

        return;
    }

    router.visit(`${principal().url}#contacto`);
}
</script>

<template>
    <header
        class="sticky top-0 z-40 border-b border-pink-100/80 bg-white/95 text-slate-700 shadow-md shadow-pink-100/50 backdrop-blur-xl"
    >
        <div class="bg-slate-900 text-xs text-white/90">
            <div
                class="mx-auto flex max-w-[88rem] items-center justify-between gap-4 px-5 py-2"
            >
                <span class="inline-flex items-center gap-2"
                    ><MapPin class="size-3" /> Eterazama, Bolivia</span
                >
            </div>
        </div>
        <div
            class="mx-auto flex max-w-[88rem] flex-wrap items-center gap-3 px-4 py-3 sm:px-5 sm:py-4"
        >
            <Link
                :href="principal()"
                class="flex min-w-0 items-center gap-2 text-base font-bold text-fuchsia-600 sm:text-lg"
                aria-label="Emma Fashion, inicio"
            >
                <img
                    src="/images/icono-emma-fashion-ef.png"
                    alt="Ícono de Emma Fashion"
                    class="size-10 rounded-xl object-cover shadow-sm"
                />
                <span class="truncate">Emma Fashion</span>
            </Link>
            <nav
                aria-label="Navegación principal"
                class="hidden items-center gap-1 rounded-full border border-pink-100 bg-pink-50/70 p-1 shadow-xs md:flex"
            >
                <Link
                    :href="principal()"
                    class="inline-flex items-center gap-1.5 rounded-full px-3.5 py-1.5 text-sm font-semibold transition-all duration-200"
                    :class="
                        page.url === '/'
                            ? 'bg-gradient-to-r from-pink-500 to-fuchsia-600 text-white shadow-sm shadow-pink-200'
                            : 'text-slate-700 hover:bg-white hover:text-fuchsia-700 hover:shadow-xs'
                    "
                >
                    <Home class="size-3.5" />
                    Inicio
                </Link>
                <Link
                    :href="catalogo()"
                    class="inline-flex items-center gap-1.5 rounded-full px-3.5 py-1.5 text-sm font-semibold transition-all duration-200"
                    :class="
                        page.url.startsWith('/catalogo')
                            ? 'bg-gradient-to-r from-pink-500 to-fuchsia-600 text-white shadow-sm shadow-pink-200'
                            : 'text-slate-700 hover:bg-white hover:text-fuchsia-700 hover:shadow-xs'
                    "
                >
                    <LayoutGrid class="size-3.5" />
                    Catálogo
                </Link>
                <button
                    type="button"
                    class="inline-flex cursor-pointer items-center gap-1.5 rounded-full px-3.5 py-1.5 text-sm font-semibold text-slate-700 transition-all duration-200 hover:bg-white hover:text-fuchsia-700 hover:shadow-xs"
                    @click="goToContact"
                >
                    <Phone class="size-3.5" />
                    Contacto
                </button>
            </nav>
            <form
                class="order-last flex w-full items-center gap-2 rounded-lg border border-pink-100 bg-pink-50/40 px-3 md:order-none md:ml-auto md:min-w-64 md:flex-1"
                @submit.prevent="searchProducts"
            >
                <Search class="size-4 shrink-0" />
                <input
                    v-model="search"
                    aria-label="Buscar productos"
                    placeholder="Buscar prendas..."
                    class="min-w-0 flex-1 bg-transparent py-2.5 text-sm outline-none"
                />
                <button
                    type="submit"
                    class="text-xs font-semibold text-pink-600"
                >
                    Buscar
                </button>
            </form>
            <slot name="catalog-actions" />

            <template v-if="esCliente">
                <div class="ml-auto flex shrink-0 items-center gap-2.5 md:ml-0">
                    <Link
                        :href="perfil()"
                        aria-label="Mi cuenta"
                        class="group hidden h-11 items-center gap-2 rounded-2xl border border-pink-200 bg-gradient-to-r from-pink-50 to-fuchsia-50 px-3 shadow-sm transition-all hover:border-pink-400 hover:shadow-md sm:flex"
                    >
                        <span
                            class="flex h-9 w-9 items-center justify-center rounded-xl bg-gradient-to-br from-pink-500 to-fuchsia-600 text-white shadow-md shadow-pink-200 transition-transform group-hover:scale-105"
                        >
                            <UserRound class="h-5 w-5" />
                        </span>
                        <span class="text-sm font-bold text-slate-800">
                            Mi cuenta
                        </span>
                    </Link>
                    <Link
                        :href="perfil()"
                        aria-label="Mi cuenta"
                        class="flex h-11 w-11 items-center justify-center rounded-2xl bg-gradient-to-br from-pink-500 to-fuchsia-600 text-white shadow-md shadow-pink-200 sm:hidden"
                    >
                        <UserRound class="h-5 w-5" />
                    </Link>
                    <Link
                        :href="carrito()"
                        aria-label="Mi carrito"
                        class="relative flex h-11 w-11 items-center justify-center rounded-2xl bg-white text-pink-600 shadow-md ring-1 ring-pink-100 transition hover:bg-pink-50"
                    >
                        <ShoppingBag class="h-5 w-5" />
                        <span
                            class="absolute -top-1 -right-1 flex h-5 min-w-5 items-center justify-center rounded-full bg-pink-500 px-1 text-[10px] font-bold text-white"
                            >{{ totalItems }}</span
                        >
                    </Link>
                    <Link
                        :href="logout()"
                        method="post"
                        as="button"
                        aria-label="Cerrar sesión"
                        class="flex h-11 w-11 cursor-pointer items-center justify-center rounded-2xl bg-white text-rose-500 shadow-md ring-1 ring-pink-100 transition-colors hover:bg-rose-50"
                    >
                        <LogOut class="h-5 w-5" />
                    </Link>
                </div>
            </template>
            <template v-else>
                <Link
                    :href="carrito()"
                    aria-label="Carrito"
                    class="relative ml-auto md:ml-0"
                >
                    <ShoppingBag class="size-5" />
                    <span
                        v-if="totalItems > 0"
                        class="absolute -top-2 -right-2 flex h-4 min-w-4 items-center justify-center rounded-full bg-pink-500 px-1 text-[10px] font-bold text-white"
                        >{{ totalItems }}</span
                    >
                </Link>
                <Link
                    :href="
                        page.props.auth?.user
                            ? dashboard()
                            : login({ query: { cliente: 1 } })
                    "
                    class="hidden rounded-xl bg-gradient-to-r from-rose-500 to-fuchsia-600 px-5 py-2.5 text-sm font-semibold text-white shadow-md shadow-pink-200 transition hover:-translate-y-0.5 hover:shadow-lg sm:inline-flex"
                    >{{
                        page.props.auth?.user ? 'Panel' : 'Iniciar sesión'
                    }}</Link
                >
            </template>

            <button
                type="button"
                class="inline-flex size-9 items-center justify-center rounded-lg border border-pink-100 text-fuchsia-600 sm:hidden"
                :aria-label="mobileMenuOpen ? 'Cerrar menú' : 'Abrir menú'"
                @click="mobileMenuOpen = !mobileMenuOpen"
            >
                <X v-if="mobileMenuOpen" class="size-5" />
                <Menu v-else class="size-5" />
            </button>
        </div>
        <div
            v-if="mobileMenuOpen"
            class="grid gap-1 border-t border-pink-100 bg-white px-4 py-3 text-sm font-semibold text-slate-700 sm:hidden"
        >
            <Link
                :href="principal()"
                class="rounded-lg px-3 py-2 hover:bg-pink-50"
                >Inicio</Link
            >
            <Link
                :href="catalogo()"
                class="rounded-lg px-3 py-2 hover:bg-pink-50"
                >Catálogo</Link
            >
            <button
                type="button"
                class="rounded-lg px-3 py-2 text-left hover:bg-pink-50"
                @click="goToContact"
            >
                Contacto
            </button>
            <template v-if="esCliente">
                <Link
                    :href="perfil()"
                    class="rounded-lg px-3 py-2 hover:bg-pink-50"
                    >Mi cuenta</Link
                >
                <Link
                    :href="logout()"
                    method="post"
                    as="button"
                    class="rounded-lg px-3 py-2 text-left text-rose-600 hover:bg-rose-50"
                    >Cerrar sesión</Link
                >
            </template>
            <Link
                v-else
                :href="
                    page.props.auth?.user
                        ? dashboard()
                        : login({ query: { cliente: 1 } })
                "
                class="rounded-lg bg-gradient-to-r from-rose-500 to-fuchsia-600 px-3 py-2 text-center text-white"
                >{{
                    page.props.auth?.user ? 'Ir al panel' : 'Iniciar sesión'
                }}</Link
            >
        </div>
        <nav class="bg-gradient-to-r from-fuchsia-700 to-pink-600 text-white">
            <div
                class="mx-auto flex max-w-[88rem] items-center gap-4 overflow-x-auto px-4 py-2.5 text-[11px] font-semibold tracking-wide whitespace-nowrap sm:gap-6 sm:px-5 sm:py-3 sm:text-xs"
            >
                <Link
                    :href="catalogo()"
                    class="transition-opacity hover:opacity-85"
                    >CATEGORÍAS</Link
                >
                <Link
                    :href="principal({ query: {} }).url + '#nuevos'"
                    class="transition-opacity hover:opacity-85"
                    >NOVEDADES</Link
                >
                <a
                    href="https://wa.me/59174828621"
                    class="ml-auto inline-flex items-center gap-2 transition-opacity hover:opacity-85"
                    ><MessageCircle class="size-4" /> WHATSAPP</a
                >
            </div>
        </nav>
    </header>
</template>
