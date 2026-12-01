<script setup lang="ts">
import { Head, Link, router } from '@inertiajs/vue3';
import { FileDown, ShoppingCart, TrendingUp } from 'lucide-vue-next';
import { computed, ref, watch } from 'vue';
import ManagementHero from '@/components/ManagementHero.vue';
import { Badge } from '@/components/ui/badge';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import {
    Select,
    SelectContent,
    SelectItem,
    SelectTrigger,
    SelectValue,
} from '@/components/ui/select';
import { compras, ventas } from '@/routes/reportes';
import { vistaPdf as comprasVistaPdf } from '@/routes/reportes/compras';
import type { Categoria, Proveedor } from '@/types';

type DetalleReporte = {
    compra_id: number;
    numero_compra: string;
    fecha: string;
    proveedor: string;
    categoria: string;
    marca: string;
    genero: string;
    descripcion: string;
    cantidad: number;
    precio_unitario: number;
    subtotal: number;
};

type ResumenProducto = {
    descripcion: string;
    categoria: string;
    marca: string;
    genero: string;
    cantidad: number;
    stock: number;
    precio_unitario: number;
    subtotal: number;
};

type ResumenProveedor = {
    proveedor: string;
    total_productos: number;
    total_compra: number;
};

type ReporteCompras = {
    detalles: DetalleReporte[];
    resumen_producto: ResumenProducto[];
    resumen_proveedor: ResumenProveedor[];
    total_compras: number;
    total_productos: number;
    monto_total: number;
};

type Props = {
    reporte: ReporteCompras;
    proveedores: Proveedor[];
    categorias: Categoria[];
    filtros: {
        fecha_inicio?: string;
        fecha_fin?: string;
        proveedor_id?: string;
        categoria_id?: string;
    };
};

const props = defineProps<Props>();

defineOptions({
    layout: {
        breadcrumbs: [{ title: 'Reporte de Compras', href: compras() }],
    },
});

const fechaInicio = ref(props.filtros.fecha_inicio ?? '');
const fechaFin = ref(props.filtros.fecha_fin ?? '');
const proveedorId = ref(props.filtros.proveedor_id ?? '');
const categoriaId = ref(props.filtros.categoria_id ?? '');

function generateReport() {
    const params: Record<string, string> = {};

    if (fechaInicio.value) {
        params.fecha_inicio = fechaInicio.value;
    }

    if (fechaFin.value) {
        params.fecha_fin = fechaFin.value;
    }

    if (proveedorId.value && proveedorId.value !== 'all') {
        params.proveedor_id = proveedorId.value;
    }

    if (categoriaId.value && categoriaId.value !== 'all') {
        params.categoria_id = categoriaId.value;
    }

    router.get(compras(), params, { preserveState: true, replace: true });
}

function downloadPdf() {
    const params = new URLSearchParams();

    if (fechaInicio.value) {
        params.set('fecha_inicio', fechaInicio.value);
    }

    if (fechaFin.value) {
        params.set('fecha_fin', fechaFin.value);
    }

    if (proveedorId.value && proveedorId.value !== 'all') {
        params.set('proveedor_id', proveedorId.value);
    }

    if (categoriaId.value && categoriaId.value !== 'all') {
        params.set('categoria_id', categoriaId.value);
    }

    router.visit(comprasVistaPdf({ query: Object.fromEntries(params) }));
}

function clearFilters() {
    fechaInicio.value = '';
    fechaFin.value = '';
    proveedorId.value = '';
    categoriaId.value = '';
}

watch([fechaInicio, fechaFin, proveedorId, categoriaId], generateReport);

function formatCurrency(value: string | number): string {
    const num = typeof value === 'string' ? parseFloat(value) : value;

    return new Intl.NumberFormat('es-BO', {
        style: 'currency',
        currency: 'BOB',
        minimumFractionDigits: 2,
    }).format(num);
}

function formatDate(date: string | Date | null): string {
    if (!date) {
        return '---';
    }

    const d = new Date(date);
    const day = String(d.getUTCDate()).padStart(2, '0');
    const month = String(d.getUTCMonth() + 1).padStart(2, '0');
    const year = d.getUTCFullYear();

    return `${day}-${month}-${year}`;
}

type DetalleAgrupado = DetalleReporte & {
    showProveedor: boolean;
    proveedorRowSpan: number;
};

const detallesAgrupados = computed<DetalleAgrupado[]>(() => {
    const consolidatedMap = new Map<string, DetalleReporte>();

    for (const detalle of props.reporte.detalles) {
        const key = `${detalle.compra_id}|${detalle.descripcion}|${detalle.precio_unitario}`;
        const existing = consolidatedMap.get(key);

        if (existing) {
            existing.cantidad += Number(detalle.cantidad);
            existing.subtotal += Number(detalle.subtotal);
        } else {
            consolidatedMap.set(key, {
                ...detalle,
                cantidad: Number(detalle.cantidad),
                precio_unitario: Number(detalle.precio_unitario),
                subtotal: Number(detalle.subtotal),
            });
        }
    }

    const byProveedor = new Map<string, DetalleReporte[]>();
    for (const item of consolidatedMap.values()) {
        const group = byProveedor.get(item.proveedor) ?? [];
        group.push(item);
        byProveedor.set(item.proveedor, group);
    }

    const result: DetalleAgrupado[] = [];
    for (const items of byProveedor.values()) {
        items.forEach((item, idx) => {
            result.push({
                ...item,
                showProveedor: idx === 0,
                proveedorRowSpan: items.length,
            });
        });
    }

    return result;
});

</script>

<template>
    <Head title="Reporte de Compras" />

    <div
        class="flex h-full flex-1 flex-col gap-6 rounded-xl bg-gradient-to-br from-violet-100 via-fuchsia-50 to-pink-100 p-4"
    >
        <div
            class="flex flex-wrap items-center gap-2 rounded-2xl border border-pink-100 bg-white/90 p-2 shadow-sm"
        >
            <Button
                as-child
                class="rounded-xl bg-gradient-to-r from-pink-600 to-fuchsia-600 text-white shadow-sm"
            >
                <Link :href="compras()"
                    ><ShoppingCart class="mr-2 h-4 w-4" />Compras</Link
                >
            </Button>
            <Button
                as-child
                variant="ghost"
                class="rounded-xl text-fuchsia-700 hover:bg-fuchsia-50"
            >
                <Link :href="ventas()"
                    ><TrendingUp class="mr-2 h-4 w-4" />Ventas</Link
                >
            </Button>
        </div>

        <ManagementHero
            title="Reporte de Compras"
            description="Análisis detallado de las compras realizadas."
        >
            <template #icon><ShoppingCart class="h-7 w-7" /></template>
            <Button
                class="bg-gradient-to-r from-pink-600 to-fuchsia-600 text-white shadow-md hover:opacity-90"
                @click="downloadPdf"
            >
                <FileDown class="mr-2 h-4 w-4" />
                Generar PDF
            </Button>
        </ManagementHero>

        <!-- Filters -->
        <div
            class="overflow-hidden rounded-2xl border border-pink-100 bg-white/90 shadow-sm"
        >
            <div class="border-b px-6 py-4">
                <h3 class="text-base font-semibold">Filtros de Búsqueda</h3>
            </div>
            <div
                class="grid grid-cols-1 gap-4 p-6 md:grid-cols-2 xl:grid-cols-4"
            >
                <div class="grid gap-2">
                    <Label>Fecha Inicial</Label>
                    <Input type="date" v-model="fechaInicio" />
                </div>
                <div class="grid gap-2">
                    <Label>Fecha Final</Label>
                    <Input type="date" v-model="fechaFin" :min="fechaInicio" />
                </div>
                <div class="grid gap-2">
                    <Label>Proveedor</Label>
                    <Select v-model="proveedorId">
                        <SelectTrigger>
                            <SelectValue placeholder="Todos los proveedores" />
                        </SelectTrigger>
                        <SelectContent>
                            <SelectItem value="all"
                                >Todos los proveedores</SelectItem
                            >
                            <SelectItem
                                v-for="p in proveedores"
                                :key="p.id"
                                :value="String(p.id)"
                            >
                                {{ p.nombre }}
                            </SelectItem>
                        </SelectContent>
                    </Select>
                </div>
                <div class="grid gap-2">
                    <Label>Categorías</Label>
                    <Select v-model="categoriaId">
                        <SelectTrigger>
                            <SelectValue placeholder="Todas las categorías" />
                        </SelectTrigger>
                        <SelectContent>
                            <SelectItem value="all"
                                >Todas las categorías</SelectItem
                            >
                            <SelectItem
                                v-for="c in categorias"
                                :key="c.id"
                                :value="String(c.id)"
                            >
                                {{ c.nombre }}
                            </SelectItem>
                        </SelectContent>
                    </Select>
                </div>
            </div>
            <div class="flex gap-2 border-t px-6 py-3">
                <Button variant="outline" @click="clearFilters">
                    Limpiar Filtros
                </Button>
            </div>
        </div>

        <!-- Detail Table -->
        <div
            class="overflow-hidden rounded-2xl border border-pink-100 bg-white/90 shadow-sm"
        >
            <div class="border-b px-4 py-3">
                <h3 class="text-sm font-semibold text-slate-800">
                    Detalle Completo de Productos Comprados
                </h3>
            </div>

            <div v-if="detallesAgrupados.length > 0">
                <div class="overflow-x-auto">
                    <table class="w-full text-sm">
                        <thead>
                            <tr class="border-b border-fuchsia-200 bg-white/80 text-left text-slate-700">
                                <th class="px-4 py-3 text-center font-semibold text-slate-700">Nro</th>
                                <th class="px-4 py-3 font-semibold text-slate-700">Fecha</th>
                                <th class="px-4 py-3 font-semibold text-slate-700">Proveedor</th>
                                <th class="px-4 py-3 font-semibold text-slate-700">Categoría</th>
                                <th class="px-4 py-3 font-semibold text-slate-700">Marca</th>
                                <th class="px-4 py-3 font-semibold text-slate-700">Género</th>
                                <th class="px-4 py-3 font-semibold text-slate-700">
                                    Descripción
                                </th>
                                <th class="px-4 py-3 text-center font-semibold text-slate-700">
                                    Cantidad
                                </th>
                                <th class="px-4 py-3 text-right font-semibold text-slate-700">
                                    P. Unitario
                                </th>
                                <th class="px-4 py-3 text-right font-semibold text-slate-700">
                                    Subtotal
                                </th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr
                                v-for="(detalle, index) in detallesAgrupados"
                                :key="`${detalle.compra_id}-${detalle.descripcion}-${index}`"
                                class="border-b border-fuchsia-100 transition-colors last:border-0 odd:bg-white/85 even:bg-pink-50/60 hover:bg-fuchsia-100/70"
                            >
                                <td class="px-4 py-3 text-center text-xs font-medium text-slate-500">
                                    {{ index + 1 }}
                                </td>
                                <td class="px-4 py-3 whitespace-nowrap text-sm text-slate-600">
                                    {{ formatDate(detalle.fecha) }}
                                </td>
                                <td
                                    v-if="detalle.showProveedor"
                                    :rowspan="detalle.proveedorRowSpan"
                                    class="border-x border-fuchsia-100/80 bg-white/95 px-4 py-3 align-middle text-sm font-medium text-slate-800"
                                >
                                    {{ detalle.proveedor }}
                                </td>
                                <td class="px-4 py-3">
                                    <Badge class="border border-fuchsia-200 bg-fuchsia-100/80 px-2.5 py-0.5 text-xs font-medium text-fuchsia-800 shadow-none">{{
                                        detalle.categoria
                                    }}</Badge>
                                </td>
                                <td class="px-4 py-3 text-sm text-slate-700">
                                    {{ detalle.marca }}
                                </td>
                                <td class="px-4 py-3">
                                    <Badge class="border border-slate-200 bg-white px-2.5 py-0.5 text-xs font-medium text-slate-700 shadow-none">{{
                                        detalle.genero === 'femenino'
                                            ? 'Femenino'
                                            : detalle.genero === 'masculino'
                                              ? 'Masculino'
                                              : detalle.genero
                                    }}</Badge>
                                </td>
                                <td
                                    class="max-w-[240px] truncate px-4 py-3 text-sm font-medium text-slate-800"
                                    :title="detalle.descripcion"
                                >
                                    {{ detalle.descripcion }}
                                </td>
                                <td class="px-4 py-3 text-center text-sm text-slate-800">
                                    <span class="inline-flex min-w-8 justify-center rounded-full border border-fuchsia-200 bg-fuchsia-100/80 px-2.5 py-0.5 text-xs font-semibold text-fuchsia-800">
                                        {{ detalle.cantidad }}
                                    </span>
                                </td>
                                <td class="px-4 py-3 text-right whitespace-nowrap text-sm text-slate-600">
                                    {{ formatCurrency(detalle.precio_unitario) }}
                                </td>
                                <td class="px-4 py-3 text-right whitespace-nowrap text-sm font-semibold text-pink-700">
                                    {{ formatCurrency(detalle.subtotal) }}
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <div v-else class="px-6 py-14 text-center">
                <div
                    class="mx-auto mb-4 flex h-16 w-16 items-center justify-center rounded-full bg-pink-50"
                >
                    <ShoppingCart class="h-7 w-7 text-pink-300" />
                </div>
                <p class="text-sm font-medium text-slate-600">
                    No hay compras registradas para mostrar.
                </p>
                <p class="mt-1 text-xs text-slate-400">
                    Ajusta los filtros de búsqueda o registra nuevas compras.
                </p>
            </div>
        </div>

        <!-- Summary by Supplier -->
        <div
            class="overflow-hidden rounded-2xl border border-pink-100 bg-white/90 shadow-sm"
        >
            <div class="border-b px-6 py-4">
                <h3 class="text-base font-semibold">
                    Resumen de Compras por Proveedor
                </h3>
            </div>

            <div v-if="reporte.resumen_proveedor.length > 0">
                <table class="w-full text-sm">
                    <thead>
                        <tr class="border-b border-fuchsia-200 bg-white/80 text-left text-slate-700">
                            <th class="px-4 py-3 font-semibold text-slate-700">Nro</th>
                            <th class="px-4 py-3 font-semibold text-slate-700">Proveedor</th>
                            <th class="px-4 py-3 text-center font-semibold text-slate-700">
                                Total Productos
                            </th>
                            <th class="px-4 py-3 text-right font-semibold text-slate-700">
                                Total Compra
                            </th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr
                            v-for="(
                                resumen, index
                            ) in reporte.resumen_proveedor"
                            :key="resumen.proveedor"
                            class="border-b border-fuchsia-100 transition-colors last:border-0 odd:bg-white/85 even:bg-pink-50/60 hover:bg-fuchsia-100/70"
                        >
                            <td class="px-4 py-3 text-center text-xs font-medium text-slate-500">
                                {{ index + 1 }}
                            </td>
                            <td class="px-4 py-3 text-sm font-medium text-slate-800">
                                {{ resumen.proveedor }}
                            </td>
                            <td class="px-4 py-3 text-center">
                                <span class="inline-flex min-w-8 justify-center rounded-full border border-fuchsia-200 bg-fuchsia-100/80 px-2.5 py-0.5 text-xs font-semibold text-fuchsia-800">
                                    {{ resumen.total_productos }}
                                </span>
                            </td>
                            <td class="px-4 py-3 text-right text-sm font-semibold text-pink-700">
                                {{ formatCurrency(resumen.total_compra) }}
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <div v-else class="px-6 py-10 text-center">
                <p class="text-sm text-slate-400">
                    Sin datos de proveedores para los filtros seleccionados.
                </p>
            </div>
        </div>

        <!-- Totals -->
        <div
            class="overflow-hidden rounded-2xl border border-pink-100 bg-white/90 shadow-sm"
        >
            <div class="border-b px-6 py-4">
                <h3 class="text-base font-semibold">Totales Generales</h3>
            </div>
            <div class="grid grid-cols-1 gap-4 p-6 md:grid-cols-3">
                <div
                    class="rounded-xl border border-pink-100 bg-gradient-to-br from-pink-50/50 to-white p-5 text-center"
                >
                    <p class="text-xs font-medium text-slate-500">
                        Total de Compras
                    </p>
                    <p class="mt-1 text-2xl font-bold text-slate-800">
                        {{ reporte.total_compras }}
                    </p>
                </div>
                <div
                    class="rounded-xl border border-pink-100 bg-gradient-to-br from-fuchsia-50/50 to-white p-5 text-center"
                >
                    <p class="text-xs font-medium text-slate-500">
                        Total de Productos Comprados
                    </p>
                    <p class="mt-1 text-2xl font-bold text-slate-800">
                        {{ reporte.total_productos }}
                        <span class="text-sm font-medium text-slate-500"
                            >productos</span
                        >
                    </p>
                </div>
                <div
                    class="rounded-xl border border-pink-100 bg-gradient-to-br from-rose-50/50 to-white p-5 text-center"
                >
                    <p class="text-xs font-medium text-slate-500">
                        Monto Total Comprado
                    </p>
                    <p class="mt-1 text-2xl font-bold text-slate-800">
                        {{ formatCurrency(reporte.monto_total) }}
                    </p>
                </div>
            </div>
        </div>
    </div>
</template>
