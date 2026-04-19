<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

class Usuario extends Authenticatable
{
    use HasApiTokens, HasFactory, Notifiable;

    protected $table = 'usuarios';

    protected $fillable = [
        'nombre',
        'email',
        'password',
        'rol_id',
        'maestro_id',
        'estudiante_id',
        'activo',
    ];

    protected $hidden = [
        'password',
        'remember_token',
    ];

    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password'          => 'hashed',
            'activo'            => 'boolean',
        ];
    }

    // ── Helpers ─────────────────────────────────────────

    /**
     * Verificar si el usuario tiene un rol específico
     */
    public function tieneRol(string $rol): bool
    {
        return $this->rol && $this->rol->nombre === $rol;
    }

    /**
     * Verificar si el usuario es admin
     */
    public function esAdmin(): bool
    {
        return $this->tieneRol('admin');
    }

    /**
     * Verificar si el usuario es maestro
     */
    public function esMaestro(): bool
    {
        return $this->tieneRol('maestro');
    }

    /**
     * Verificar si el usuario es estudiante
     */
    public function esEstudiante(): bool
    {
        return $this->tieneRol('estudiante');
    }

    // ── Relaciones ──────────────────────────────────────

    public function rol()
    {
        return $this->belongsTo(Rol::class);
    }

    public function maestro()
    {
        return $this->belongsTo(Maestro::class);
    }

    public function estudiante()
    {
        return $this->belongsTo(Estudiante::class);
    }
}
