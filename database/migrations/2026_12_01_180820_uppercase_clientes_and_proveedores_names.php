<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        DB::table('clientes')
            ->select(['id', 'nombre', 'apellido'])
            ->orderBy('id')
            ->chunkById(200, function ($clientes): void {
                foreach ($clientes as $cliente) {
                    $nombre = $cliente->nombre !== null
                        ? mb_strtoupper(trim($cliente->nombre), 'UTF-8')
                        : null;
                    $apellido = $cliente->apellido !== null && trim($cliente->apellido) !== ''
                        ? mb_strtoupper(trim($cliente->apellido), 'UTF-8')
                        : null;

                    DB::table('clientes')
                        ->where('id', $cliente->id)
                        ->update([
                            'nombre' => $nombre,
                            'apellido' => $apellido,
                        ]);
                }
            });

        DB::table('proveedores')
            ->select(['id', 'nombre'])
            ->orderBy('id')
            ->chunkById(200, function ($proveedores): void {
                foreach ($proveedores as $proveedor) {
                    $nombre = $proveedor->nombre !== null
                        ? mb_strtoupper(trim($proveedor->nombre), 'UTF-8')
                        : null;

                    DB::table('proveedores')
                        ->where('id', $proveedor->id)
                        ->update([
                            'nombre' => $nombre,
                        ]);
                }
            });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        // La normalización a mayúsculas no es reversible de forma unívoca.
    }
};
