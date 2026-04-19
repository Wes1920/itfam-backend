<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Estudiante extends Model
{
    protected $table = 'estudiantes';

    protected $fillable = [
        'apellidos',
        'nombres',
        'sexo',
        'nacimiento',
        'activo',
    ];

    protected function casts(): array
    {
        return [
            'nacimiento' => 'date',
            'activo'     => 'boolean',
        ];
    }

    // ── Accessors ───────────────────────────────────────

    public function getNombreCompletoAttribute(): string
    {
        return $this->apellidos . ', ' . $this->nombres;
    }

    // ── Relaciones ──────────────────────────────────────

    public function inscripciones()
    {
        return $this->hasMany(Inscripcion::class);
    }

    public function cursos()
    {
        return $this->belongsToMany(Curso::class, 'inscripciones')
                    ->withPivot('anio_escolar', 'numero_lista', 'activo')
                    ->withTimestamps();
    }

    public function usuario()
    {
        return $this->hasOne(Usuario::class);
    }
}
