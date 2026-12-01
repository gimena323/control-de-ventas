<script setup lang="ts">
import { Link } from '@inertiajs/vue3';
import { MessageCircle } from 'lucide-vue-next';
import { catalogo } from '@/routes';
</script>

<template>
    <footer
        id="contacto"
        class="relative z-10 bg-gradient-to-br from-slate-900 to-slate-800 text-slate-300"
    >
        <div
            class="mx-auto grid max-w-[88rem] gap-8 px-5 py-10 sm:grid-cols-3"
        >
            <div>
                <div class="flex items-center gap-2">
                    <img
                        src="/images/icono-emma-fashion-ef.png"
                        alt="Ícono de Emma Fashion"
                        class="size-8 rounded-lg object-cover"
                    />
                    <p class="text-lg font-bold text-white">Emma Fashion</p>
                </div>
                <p class="mt-3 text-sm leading-relaxed">
                    Moda y prendas para tu estilo. Cada pieza seleccionada con
                    amor para que te sientas única.
                </p>
            </div>
            <div>
                <p class="mb-4 text-sm font-semibold text-white">Contacto</p>
                <p class="text-sm">Eterazama, Bolivia</p>
                <a
                    href="https://wa.me/59174828621"
                    target="_blank"
                    rel="noopener noreferrer"
                    class="mt-2 inline-flex items-center gap-2 text-sm transition-colors hover:text-pink-300"
                    ><MessageCircle class="size-4" /> WhatsApp: +591 74828621</a
                >
            </div>
            <div>
                <p class="mb-4 text-sm font-semibold text-white">
                    Nuestra colección
                </p>
                <Link
                    :href="catalogo()"
                    class="text-sm transition-colors hover:text-pink-300"
                    >Explorar catálogo</Link
                >
            </div>
        </div>
        <div class="border-t border-white/10 px-5 py-5 text-center">
            <p class="text-xs text-slate-400">
                &copy; {{ new Date().getFullYear() }} Emma Fashion. Todos los
                derechos reservados.
            </p>
        </div>
    </footer>
</template>
