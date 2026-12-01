<?php

use App\Models\Cliente;
use App\Models\Proveedor;
use App\Models\Role;
use App\Models\User;
use Database\Seeders\PermissionsSeeder;

beforeEach(function () {
    $this->seed(PermissionsSeeder::class);

    $this->admin = User::factory()->create(['role' => Role::ADMIN]);
    $role = Role::where('nombre', Role::ADMIN)->firstOrFail();
    $this->admin->roles()->sync([$role->id]);
});

test('guarda y actualiza el nombre y apellido de clientes en mayúsculas en la base de datos', function () {
    $this->actingAs($this->admin)->post(route('clientes.store'), [
        'nombre' => 'juan alex',
        'apellido' => 'peñaranda gómez',
        'ci_nit' => '9876543',
        'telefono' => '71234567',
        'email' => 'juan@example.com',
    ])->assertRedirect(route('clientes.index'))->assertSessionHasNoErrors();

    $cliente = Cliente::where('ci_nit', '9876543')->sole();

    expect($cliente->nombre)->toBe('JUAN ALEX')
        ->and($cliente->apellido)->toBe('PEÑARANDA GÓMEZ')
        ->and($cliente->email)->toBe('juan@example.com');

    $this->actingAs($this->admin)->patch(route('clientes.update', $cliente), [
        'nombre' => 'juan alex peñaranda',
        'apellido' => null,
        'ci_nit' => '9876543',
        'telefono' => '71234567',
        'email' => 'juan@example.com',
    ])->assertRedirect(route('clientes.index'))->assertSessionHasNoErrors();

    $cliente->refresh();

    expect($cliente->nombre)->toBe('JUAN ALEX PEÑARANDA')
        ->and($cliente->apellido)->toBeNull();
});

test('guarda y actualiza el nombre de proveedores en mayúsculas en la base de datos', function () {
    $this->actingAs($this->admin)->post(route('proveedores.store'), [
        'nombre' => 'mehaline ayala zeballos',
        'ci_nit' => '1727828',
        'telefono' => '65272729',
        'email' => 'meha@gmail.com',
    ])->assertRedirect(route('proveedores.index'))->assertSessionHasNoErrors();

    $proveedor = Proveedor::where('ci_nit', '1727828')->sole();

    expect($proveedor->nombre)->toBe('MEHALINE AYALA ZEBALLOS')
        ->and($proveedor->email)->toBe('meha@gmail.com');

    $this->actingAs($this->admin)->patch(route('proveedores.update', $proveedor), [
        'nombre' => 'isac llanos jaldín',
        'ci_nit' => '1727828',
        'telefono' => '65272729',
    ])->assertRedirect(route('proveedores.index'))->assertSessionHasNoErrors();

    expect($proveedor->fresh()->nombre)->toBe('ISAC LLANOS JALDÍN');
});

test('guarda el nombre y apellidos de los usuarios en mayúsculas sin alterar su correo', function () {
    $user = User::factory()->create([
        'name' => null,
        'nombres' => 'kenia',
        'apellido_paterno' => 'pari',
        'apellido_materno' => 'choque',
        'email' => 'keniapari@gmail.com',
    ]);

    expect($user->name)->toBe('KENIA PARI CHOQUE')
        ->and($user->nombres)->toBe('KENIA')
        ->and($user->apellido_paterno)->toBe('PARI')
        ->and($user->apellido_materno)->toBe('CHOQUE')
        ->and($user->email)->toBe('keniapari@gmail.com');
});
