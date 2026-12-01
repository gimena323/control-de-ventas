<?php

namespace App\Models;

use Database\Factories\ProveedorFactory;
use Illuminate\Database\Eloquent\Attributes\Fillable;
use Illuminate\Database\Eloquent\Casts\Attribute;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;

#[Fillable(['nombre', 'ci_nit', 'telefono', 'direccion', 'email'])]
class Proveedor extends Model
{
    protected $table = 'proveedores';

    /** @use HasFactory<ProveedorFactory> */
    use HasFactory;

    use SoftDeletes;

    protected function casts(): array
    {
        return [
            'created_at' => 'datetime',
            'updated_at' => 'datetime',
        ];
    }

    /**
     * Normaliza el nombre del proveedor en mayúsculas al persistirse.
     */
    protected function nombre(): Attribute
    {
        return Attribute::make(
            set: fn (?string $value): ?string => $value === null
                ? null
                : mb_strtoupper(trim($value), 'UTF-8'),
        );
    }

    public function compras(): HasMany
    {
        return $this->hasMany(Compra::class);
    }
}
