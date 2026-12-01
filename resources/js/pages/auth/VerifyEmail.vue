<script setup lang="ts">
import { Form, Head } from '@inertiajs/vue3';
import TextLink from '@/components/TextLink.vue';
import { Button } from '@/components/ui/button';
import { Spinner } from '@/components/ui/spinner';
import { logout } from '@/routes';
import { send } from '@/routes/verification';

defineOptions({
    layout: {
        title: 'Verificar correo electrónico',
        description:
            'Por favor verifica tu dirección de correo electrónico haciendo clic en el enlace que te acabamos de enviar.',
    },
});

defineProps<{
    status?: string;
}>();
</script>

<template>
    <Head title="Verificación de correo" />

    <div
        v-if="status === 'verification-link-sent'"
        class="mb-4 rounded-xl border border-emerald-400/40 bg-emerald-500/20 px-4 py-3 text-center text-sm font-medium text-emerald-200"
    >
        Se ha enviado un nuevo enlace de verificación al correo electrónico que
        proporcionaste durante el registro.
    </div>

    <Form
        v-bind="send.form()"
        class="space-y-6 text-center"
        v-slot="{ processing }"
    >
        <Button
            :disabled="processing"
            class="h-11 w-full rounded-full bg-gradient-to-r from-rose-500 via-fuchsia-500 to-violet-500 font-semibold text-white shadow-lg shadow-pink-500/30 hover:from-rose-600 hover:to-violet-600"
        >
            <Spinner v-if="processing" />
            Reenviar correo de verificación
        </Button>

        <TextLink
            :href="logout()"
            as="button"
            class="mx-auto block text-sm font-medium text-pink-100 decoration-pink-300 hover:text-white"
        >
            Cerrar sesión
        </TextLink>
    </Form>
</template>
