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
        $normalize = static function (?string $value): ?string {
            if ($value === null) {
                return null;
            }

            $trimmed = trim($value);

            return $trimmed === '' ? null : mb_strtoupper($trimmed, 'UTF-8');
        };

        DB::table('users')
            ->select(['id', 'name', 'nombres', 'apellido_paterno', 'apellido_materno'])
            ->orderBy('id')
            ->chunkById(200, function ($users) use ($normalize): void {
                foreach ($users as $user) {
                    DB::table('users')
                        ->where('id', $user->id)
                        ->update([
                            'name' => $normalize($user->name),
                            'nombres' => $normalize($user->nombres),
                            'apellido_paterno' => $normalize($user->apellido_paterno),
                            'apellido_materno' => $normalize($user->apellido_materno),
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
