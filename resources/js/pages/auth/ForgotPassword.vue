<script setup lang="ts">
import { Form, Head } from '@inertiajs/vue3';
import InputError from '@/components/InputError.vue';
import TextLink from '@/components/TextLink.vue';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import { Spinner } from '@/components/ui/spinner';
import { login } from '@/routes';
import { email } from '@/routes/password';

defineOptions({
    layout: {
        title: '¿Olvidaste tu contraseña?',
        description: 'Ingresa tu correo electrónico para recibir un enlace de recuperación',
    },
});

defineProps<{
    status?: string;
}>();
</script>

<template>
    <Head title="¿Olvidaste tu contraseña?" />

    <div
        v-if="status"
        class="mb-4 rounded-xl border border-emerald-400/40 bg-emerald-500/20 px-4 py-3 text-center text-sm font-medium text-emerald-200"
    >
        {{ status }}
    </div>

    <div class="space-y-6">
        <Form v-bind="email.form()" v-slot="{ errors, processing }">
            <div class="grid gap-2">
                <Label for="email" class="text-sm font-semibold text-pink-50"
                    >Correo electrónico</Label
                >
                <Input
                    id="email"
                    type="email"
                    name="email"
                    autocomplete="off"
                    autofocus
                    placeholder="correo@ejemplo.com"
                    class="h-11 rounded-full border-pink-300/50 bg-[#641957] text-white placeholder:text-pink-200/70 focus:border-fuchsia-300 focus:ring-fuchsia-300/30"
                />
                <InputError :message="errors.email" />
            </div>

            <div class="my-6 flex items-center justify-start">
                <Button
                    class="h-11 w-full rounded-full bg-gradient-to-r from-rose-500 via-fuchsia-500 to-violet-500 font-semibold text-white shadow-lg shadow-pink-500/30 hover:from-rose-600 hover:to-violet-600"
                    :disabled="processing"
                    data-test="email-password-reset-link-button"
                >
                    <Spinner v-if="processing" />
                    Enviar enlace de recuperación
                </Button>
            </div>
        </Form>

        <div class="space-x-1 text-center text-sm text-pink-100/80">
            <span>O regresa a</span>
            <TextLink
                :href="login()"
                class="font-medium text-white decoration-pink-300 hover:text-pink-200"
                >iniciar sesión</TextLink
            >
        </div>
    </div>
</template>
