<!DOCTYPE html>
<html lang="es" class="notranslate" translate="no" @class(['dark' => ($appearance ?? 'system') == 'dark'])>
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <meta name="google" content="notranslate">

        {{-- Inline script to detect system dark mode preference and apply it immediately --}}
        <script>
            (function() {
                const appearance = '{{ $appearance ?? "system" }}';

                if (appearance === 'system') {
                    const prefersDark = window.matchMedia('(prefers-color-scheme: dark)').matches;

                    if (prefersDark) {
                        document.documentElement.classList.add('dark');
                    }
                }
            })();
        </script>

        {{-- Inline style to set the HTML background color based on our theme in app.css --}}
        <style>
            html {
                background-color: oklch(1 0 0);
            }

            html.dark {
                background-color: oklch(0.145 0 0);
            }
        </style>

        <link rel="icon" href="/images/icono-emma-fashion-ef.png?v=1" type="image/png">
        <link rel="apple-touch-icon" href="/images/icono-emma-fashion-ef.png?v=1">

        {{-- Metadatos SEO para Google y Redes Sociales --}}
        <meta name="description" content="Emma Fashion: Tienda de ropa de moda para damas y varones en Eterazama, Bolivia. Explora nuestro catálogo virtual de vestidos, poleras, conjuntos y realiza tus compras con pago QR.">
        <meta name="keywords" content="Emma Fashion, tienda de ropa, ropa Eterazama, ropa Cochabamba, vestidos, poleras, catálogo online Bolivia, compra ropa QR">
        <meta name="author" content="Gimena Quinaya Colque - Emma Fashion">
        <meta name="robots" content="index, follow">

        {{-- Open Graph / WhatsApp / Facebook Preview --}}
        <meta property="og:type" content="website">
        <meta property="og:url" content="https://emmafashion.pcstorepro.tech/">
        <meta property="og:title" content="Emma Fashion | Tienda de Ropa y Catálogo Online">
        <meta property="og:description" content="Explora nuestro catálogo en línea de ropa casual, vestidos y prendas de temporada con compras mediante pago por QR.">
        <meta property="og:image" content="https://emmafashion.pcstorepro.tech/images/icono-emma-fashion-ef.png">

        @vite(['resources/css/app.css', 'resources/js/app.ts'])
        <x-inertia::head>
            <title>{{ config('app.name', 'Emma Fashion') }} | Tienda de Ropa y Catálogo Online</title>
        </x-inertia::head>
    </head>
    <body class="font-sans antialiased">
        <x-inertia::app />
    </body>
</html>
