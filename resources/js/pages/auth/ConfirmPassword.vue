<script setup lang="ts">
import { Form, Head } from '@inertiajs/vue3';
import InputError from '@/components/InputError.vue';
import PasswordInput from '@/components/PasswordInput.vue';
import { Button } from '@/components/ui/button';
import { Label } from '@/components/ui/label';
import { Spinner } from '@/components/ui/spinner';
import { store } from '@/routes/password/confirm';

defineOptions({
    layout: {
        title: 'Confirma tu contraseña',
        description:
            'Esta es un área segura de la aplicación. Por favor confirma tu contraseña antes de continuar.',
    },
});
</script>

<template>
    <Head title="Confirmar contraseña" />

    <Form
        v-bind="store.form()"
        reset-on-success
        v-slot="{ errors, processing }"
    >
        <div class="space-y-6">
            <div class="grid gap-2">
                <Label
                    htmlFor="password"
                    class="text-sm font-semibold text-pink-50"
                    >Contraseña</Label
                >
                <PasswordInput
                    id="password"
                    name="password"
                    class="mt-1 block h-11 w-full rounded-full border-pink-300/50 bg-[#641957] text-white placeholder:text-pink-200/70"
                    placeholder="••••••••"
                    required
                    autocomplete="current-password"
                    autofocus
                />

                <InputError :message="errors.password" />
            </div>

            <div class="flex items-center">
                <Button
                    class="h-11 w-full rounded-full bg-gradient-to-r from-rose-500 via-fuchsia-500 to-violet-500 font-semibold text-white shadow-lg shadow-pink-500/30 hover:from-rose-600 hover:to-violet-600"
                    :disabled="processing"
                    data-test="confirm-password-button"
                >
                    <Spinner v-if="processing" />
                    Confirmar contraseña
                </Button>
            </div>
        </div>
    </Form>
</template>
