<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <title>Reporte de Ventas - Emma Fashion</title>
    <style>
        @page {
            margin: 22pt 28pt 22pt 28pt;
        }
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: Arial, Helvetica, sans-serif;
            font-size: 8.5pt;
            color: #1e293b;
            line-height: 1.3;
            background-color: #ffffff;
        }

        .page-container {
            width: 100%;
        }

        /* FONDO MARCA DE AGUA CON ROPA BOUTIQUE DIFUMINADA */
        .watermark-clothes {
            position: fixed;
            top: 10%;
            left: 10%;
            width: 80%;
            z-index: -1000;
            text-align: center;
        }
        .watermark-clothes img {
            width: 100%;
            height: auto;
        }

        /* ENCABEZADO BOUTIQUE */
        .header-card {
            width: 100%;
            table-layout: fixed;
            border-collapse: collapse;
            background-color: #fdf2f8;
            border: 1px solid #fbcfe8;
            margin-bottom: 6pt;
        }
        .header-card td.brand-side {
            width: 53%;
            padding: 5pt 10pt;
            vertical-align: middle;
        }
        .header-card td.meta-side {
            width: 47%;
            padding: 5pt 10pt;
            text-align: right;
            vertical-align: middle;
        }

        .brand-inner {
            width: 100%;
            border-collapse: collapse;
        }
        .brand-inner td {
            border: none;
            padding: 0;
            vertical-align: middle;
        }
        .brand-logo-cell {
            width: 44px;
            text-align: center;
        }
        .brand-logo-cell img {
            height: 38px;
            width: auto;
            display: block;
        }
        .brand-info-cell {
            padding-left: 10px;
        }
        .brand-name {
            font-size: 12.5pt;
            font-weight: bold;
            color: #831843;
            letter-spacing: 0.6px;
            line-height: 1;
        }
        .brand-report-title {
            font-size: 9pt;
            font-weight: bold;
            color: #be185d;
            text-transform: uppercase;
            letter-spacing: 0.4px;
            margin-top: 2px;
        }
        .brand-location {
            font-size: 7.5pt;
            color: #64748b;
            margin-top: 1px;
        }

        /* RECUADRO DERECHO DE METADATOS */
        .meta-container {
            display: inline-block;
            background-color: #ffffff;
            border: 1px solid #fbcfe8;
            padding: 3.5pt 8pt;
            text-align: left;
        }
        .meta-table {
            border-collapse: collapse;
        }
        .meta-table td {
            padding: 1.5pt 3pt;
            font-size: 8pt;
            border: none;
            vertical-align: middle;
        }
        .meta-bullet {
            color: #be185d;
            font-size: 8pt;
            font-weight: bold;
            width: 8px;
        }
        .meta-label {
            color: #475569;
            font-weight: normal;
        }
        .meta-val {
            color: #0f172a;
            font-weight: bold;
            padding-left: 4px;
        }

        /* TÍTULOS DE SECCIÓN */
        .section-bar {
            margin: 10pt 0 5pt 0;
            border-bottom: 1.5pt solid #be185d;
            padding-bottom: 3pt;
        }
        .section-bar-title {
            font-size: 9pt;
            font-weight: bold;
            color: #831843;
            text-transform: uppercase;
            letter-spacing: 0.4px;
        }

        /* TABLA PRINCIPAL DE PRODUCTOS */
        table.data-table {
            width: 100%;
            table-layout: fixed;
            border-collapse: collapse;
            margin-bottom: 10pt;
            background-color: #ffffff;
        }
        table.data-table th {
            background-color: #831843;
            color: #ffffff;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 7.5pt;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 0.3px;
            padding: 5.5pt 5pt;
            border: 1px solid #831843;
            text-align: left;
            white-space: nowrap;
        }
        table.data-table td {
            font-family: Arial, Helvetica, sans-serif;
            font-size: 8.5pt;
            font-weight: normal;
            color: #1e293b;
            padding: 5pt 5pt;
            border: 1px solid #f3d6e4;
            vertical-align: middle;
            word-wrap: break-word;
        }
        table.data-table tr:nth-child(even) td {
            background-color: #fdf6f9;
        }
        table.data-table td.party-cell {
            background-color: #ffffff;
            font-family: Arial, Helvetica, sans-serif;
            font-weight: normal;
            color: #0f172a;
            vertical-align: middle;
        }

        .text-center { text-align: center; }
        .text-right { text-align: right; }
        .font-bold { font-weight: bold; }
        .text-price { color: #831843; font-weight: bold; }
        .text-muted { color: #475569; }
        .nowrap { white-space: nowrap; }

        /* BADGES */
        .badge-cat {
            background-color: #fdf2f8;
            color: #831843;
            border: 1px solid #f5b8d5;
            padding: 2pt 6pt;
            border-radius: 3px;
            font-size: 7.5pt;
            font-weight: bold;
            display: inline-block;
        }
        .badge-qty {
            background-color: #fce7f3;
            color: #831843;
            border: 1px solid #f5b8d5;
            padding: 2pt 7pt;
            border-radius: 3px;
            font-size: 8pt;
            font-weight: bold;
            display: inline-block;
        }
        .badge-stock {
            background-color: #ecfdf5;
            color: #065f46;
            border: 1px solid #a7f3d0;
            padding: 2pt 6pt;
            border-radius: 3px;
            font-size: 8pt;
            font-weight: bold;
            display: inline-block;
        }

        /* SECCIÓN INFERIOR A 2 COLUMNAS (53% + 4% espacio + 43% = 100%) */
        .layout-two-col {
            width: 100%;
            table-layout: fixed;
            border-collapse: collapse;
            margin-top: 6pt;
        }
        .layout-two-col td {
            border: none;
            padding: 0;
            vertical-align: top;
        }

        /* RESUMEN POR CLIENTE */
        table.summary-table {
            width: 100%;
            table-layout: fixed;
            border-collapse: collapse;
            background-color: #ffffff;
        }
        table.summary-table th {
            background-color: #831843;
            color: #ffffff;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 7.5pt;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 0.3px;
            padding: 5pt 6pt;
            border: 1px solid #831843;
            text-align: left;
            white-space: nowrap;
        }
        table.summary-table td {
            font-family: Arial, Helvetica, sans-serif;
            font-size: 8.5pt;
            font-weight: normal;
            padding: 4.5pt 6pt;
            border: 1px solid #f3d6e4;
            color: #1e293b;
            word-wrap: break-word;
        }
        table.summary-table tr:nth-child(even) td {
            background-color: #fdf6f9;
        }

        /* TARJETA TOTALES GENERALES */
        .totals-card {
            width: 100%;
            table-layout: fixed;
            border-collapse: collapse;
            border: 1px solid #f5b8d5;
            background-color: #ffffff;
        }
        .totals-card th {
            background-color: #831843;
            color: #ffffff;
            font-family: Arial, Helvetica, sans-serif;
            font-size: 7.5pt;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 0.3px;
            padding: 5pt 8pt;
            border: none;
            text-align: left;
        }
        .totals-card td {
            font-family: Arial, Helvetica, sans-serif;
            font-size: 8.5pt;
            padding: 4.5pt 8pt;
            border-bottom: 1px solid #f3d6e4;
            color: #1e293b;
        }
        .totals-card tr.grand-total td {
            background-color: #fdf2f8;
            border-top: 1.5pt solid #be185d;
            font-size: 9pt;
            font-weight: bold;
            color: #831843;
            padding: 5.5pt 8pt;
        }

        /* PIE DE PÁGINA LIMPIO (SIN LÍNEA QUE INTERFIERA CON EL DISEÑO) */
        .footer-table {
            width: 100%;
            table-layout: fixed;
            border-collapse: collapse;
            margin-top: 10pt;
            padding-top: 0;
            border: none;
        }
        .footer-table td {
            border: none;
            padding: 0;
            font-size: 7.5pt;
            color: #64748b;
            vertical-align: middle;
        }
    </style>
</head>
<body>
<div class="page-container">

    <!-- MARCA DE AGUA DE FONDO CON ROPA BOUTIQUE DIFUMINADA -->
    <div class="watermark-clothes">
        <img src="{{ public_path('images/pdf-clothes-watermark.png') }}" alt="Fondo Ropa">
    </div>

    <!-- ENCABEZADO BOUTIQUE -->
    <table class="header-card">
        <tr>
            <td class="brand-side">
                <table class="brand-inner">
                    <tr>
                        <td class="brand-logo-cell">
                            <img src="{{ public_path('images/pdf-header-logo.png') }}" alt="Emma Fashion">
                        </td>
                        <td class="brand-info-cell">
                            <div class="brand-name">EMMA FASHION</div>
                            <div class="brand-report-title">REPORTE DE VENTAS</div>
                            <div class="brand-location">Trópico de Cochabamba &mdash; Eterazama, Bolivia</div>
                        </td>
                    </tr>
                </table>
            </td>
            <td class="meta-side">
                <div class="meta-container">
                    <table class="meta-table">
                        <tr>
                            <td class="meta-bullet">&bull;</td>
                            <td class="meta-label">Rango de fechas:</td>
                            <td class="meta-val">{{ $rangoFechas }}</td>
                        </tr>
                        <tr>
                            <td class="meta-bullet">&bull;</td>
                            <td class="meta-label">Generado por:</td>
                            <td class="meta-val">{{ $usuario->name }}</td>
                        </tr>
                        <tr>
                            <td class="meta-bullet">&bull;</td>
                            <td class="meta-label">Fecha de emisión:</td>
                            <td class="meta-val">{{ $fechaGeneracion }}</td>
                        </tr>
                    </table>
                </div>
            </td>
        </tr>
    </table>

    @if(count($reporte['detalles_agrupados']) > 0)
        <!-- DETALLE COMPLETO DE PRODUCTOS VENDIDOS -->
        <div class="section-bar">
            <span class="section-bar-title">Detalle Completo de Productos Vendidos</span>
        </div>

        <table class="data-table">
            <thead>
                <tr>
                    <th class="text-center" style="width: 4%;">N°</th>
                    <th style="width: 9%;">Fecha</th>
                    <th style="width: 15%;">Cliente</th>
                    <th style="width: 10%;">Categoría</th>
                    <th style="width: 10%;">Marca</th>
                    <th style="width: 8%;">Género</th>
                    <th style="width: 18%;">Descripción</th>
                    <th class="text-center" style="width: 8%;">Cantidad</th>
                    <th class="text-right" style="width: 9%;">P. Unitario</th>
                    <th class="text-right" style="width: 9%;">Subtotal</th>
                </tr>
            </thead>
            <tbody>
                @foreach($reporte['detalles_agrupados'] as $i => $detalle)
                    <tr>
                        <td class="text-center text-muted">{{ $i + 1 }}</td>
                        <td class="text-muted nowrap">{{ $detalle['fecha'] ? \Carbon\Carbon::parse($detalle['fecha'])->format('d-m-Y') : '---' }}</td>
                        @if($detalle['show_party'])
                            <td class="party-cell" rowspan="{{ $detalle['party_rowspan'] }}">
                                {{ $detalle['cliente'] }}
                            </td>
                        @endif
                        <td>
                            <span class="badge-cat">{{ $detalle['categoria'] }}</span>
                        </td>
                        <td>{{ $detalle['marca'] }}</td>
                        <td>
                            {{ $detalle['genero'] ? ucfirst($detalle['genero']) : '---' }}
                        </td>
                        <td>{{ $detalle['descripcion'] }}</td>
                        <td class="text-center">
                            <span class="badge-qty">{{ $detalle['cantidad'] }}</span>
                        </td>
                        <td class="text-right text-muted nowrap">Bs {{ number_format($detalle['precio_unitario'], 2, ',', '.') }}</td>
                        <td class="text-right text-price nowrap">Bs {{ number_format($detalle['subtotal'], 2, ',', '.') }}</td>
                    </tr>
                @endforeach
            </tbody>
        </table>

        <!-- SECCIÓN INFERIOR A 2 COLUMNAS (53% + 4% espacio + 43% = 100%) -->
        <table class="layout-two-col">
            <tr>
                <!-- COLUMNA IZQUIERDA: RESUMEN POR CLIENTE (53%) -->
                <td style="width: 53%;">
                    <div class="section-bar">
                        <span class="section-bar-title">Resumen por Cliente</span>
                    </div>
                    <table class="summary-table">
                        <thead>
                            <tr>
                                <th class="text-center" style="width: 8%;">N°</th>
                                <th style="width: 50%;">Nombre del Cliente</th>
                                <th class="text-center" style="width: 18%;">Prendas</th>
                                <th class="text-right" style="width: 24%;">Total Venta</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach($reporte['resumen_cliente'] as $i => $resumen)
                                <tr>
                                    <td class="text-center text-muted">{{ $i + 1 }}</td>
                                    <td>{{ $resumen['cliente'] }}</td>
                                    <td class="text-center">
                                        <span class="badge-qty">{{ $resumen['total_productos'] }}</span>
                                    </td>
                                    <td class="text-right text-price nowrap">Bs {{ number_format($resumen['total_venta'], 2, ',', '.') }}</td>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>
                </td>

                <!-- COLUMNA CENTRAL: ESPACIADOR LIMPIO (4%) -->
                <td style="width: 4%;"></td>

                <!-- COLUMNA DERECHA: TOTALES GENERALES (43%) -->
                <td style="width: 43%;">
                    <div class="section-bar">
                        <span class="section-bar-title">Totales Generales</span>
                    </div>
                    <table class="totals-card">
                        <thead>
                            <tr>
                                <th colspan="2">Resumen Financiero y Volumen</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td style="width: 58%;">Total de Ventas Realizadas:</td>
                                <td class="text-right font-bold">{{ $reporte['total_ventas'] }} ventas</td>
                            </tr>
                            <tr>
                                <td>Total Prendas Vendidas:</td>
                                <td class="text-right font-bold">{{ number_format($reporte['total_productos']) }} unidades</td>
                            </tr>
                            <tr class="grand-total">
                                <td>Monto Total Recaudado:</td>
                                <td class="text-right">Bs {{ number_format($reporte['monto_total'], 2, ',', '.') }}</td>
                            </tr>
                        </tbody>
                    </table>
                </td>
            </tr>
        </table>
    @else
        <div style="text-align: center; padding: 40px 20px; color: #94a3b8; border: 2px dashed #e2e8f0; border-radius: 6px; margin-top: 15px;">
            <p style="font-size: 12pt; font-weight: bold; color: #64748b; margin-bottom: 5px;">No se encontraron registros de ventas</p>
            <p style="font-size: 8.5pt;">Verifica los filtros seleccionados (rango de fechas, cliente o categoría) e intenta nuevamente.</p>
        </div>
    @endif

</div>
</body>
</html>
