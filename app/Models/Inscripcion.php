<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Inscripcion extends Model
{
    protected $table = 'inscripciones';

    // Solo tiene created_at, no updated_at
    const UPDATED_AT = null;

    protected $fillable = [
        'estudiante_id',
        'curso_id',
        'anio_escolar',
        'numero_lista',
        'activo',
    ];

    protected function casts(): array
    {
        return [
            'activo' => 'boolean',
        ];
    }

    // ── Relaciones ──────────────────────────────────────

    public function estudiante()
    {
        return $this->belongsTo(Estudiante::class);
    }

    public function curso()
    {
        return $this->belongsTo(Curso::class);
    }

    public function logrosErrores()
    {
        return $this->hasMany(LogroError::class);
    }

    public function meritos()
    {
        return $this->hasMany(Merito::class);
    }
}
