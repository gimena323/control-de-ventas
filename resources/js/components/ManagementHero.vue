<script setup lang="ts">
import type { Component } from 'vue';

defineProps<{
    title: string;
    description: string;
    icon?: Component;
}>();
</script>

<template>
    <section
        class="relative overflow-hidden rounded-[2rem] border border-white/90 bg-white shadow-[0_22px_55px_-30px_rgba(126,34,206,0.55)] ring-1 ring-pink-100"
    >
        <img
            src="/images/dashboard-boutique-hero.png"
            alt="Boutique Emma Fashion"
            class="absolute inset-0 h-full w-full object-cover object-center"
        />
        <div
            class="absolute inset-0 bg-gradient-to-r from-white/45 via-white/20 to-white/10"
        ></div>
        <div
            class="absolute inset-0 bg-gradient-to-t from-rose-950/10 via-transparent to-white/5"
        ></div>
        <div
            class="pointer-events-none absolute -bottom-20 left-1/3 size-52 rounded-full bg-fuchsia-200/35 blur-3xl"
        ></div>
        <div
            class="relative flex min-h-[144px] flex-col items-start justify-between gap-4 px-5 py-4 sm:min-h-[160px] sm:flex-row sm:items-center sm:px-7 sm:py-5"
        >
            <div class="flex max-w-2xl items-center gap-4">
                <div
                    class="flex size-16 shrink-0 items-center justify-center rounded-full bg-gradient-to-br from-pink-500 via-fuchsia-600 to-violet-800 text-white shadow-xl shadow-fuchsia-300/60 sm:size-[76px]"
                >
                    <slot name="icon">
                        <component
                            v-if="icon"
                            :is="icon"
                            class="size-7 sm:size-8"
                        />
                    </slot>
                </div>
                <div>
                    <h1
                        class="text-2xl font-black tracking-tight text-slate-950 drop-shadow-[0_1px_8px_rgba(255,255,255,0.95)] sm:text-[26px]"
                    >
                        {{ title }}
                    </h1>
                    <p
                        class="mt-1 max-w-xl text-sm font-medium text-slate-800 drop-shadow-[0_1px_6px_rgba(255,255,255,0.95)]"
                    >
                        {{ description }}
                    </p>
                </div>
            </div>
            <div class="flex w-full flex-wrap items-center gap-2 sm:w-auto">
                <slot />
            </div>
        </div>
    </section>
</template>
