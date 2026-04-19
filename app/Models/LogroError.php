<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class LogroError extends Model
{
    protected $table = 'logros_errores';

    // Solo tiene created_at, no updated_at
    const UPDATED_AT = null;

    protected $fillable = [
        'inscripcion_id',
        'maestro_id',
        'tipo',
        'descripcion',
        'accion_correctiva',
        'fecha',
    ];

    protected function casts(): array
    {
        return [
            'fecha' => 'date',
        ];
    }

    // ── Relaciones ──────────────────────────────────────

    public function inscripcion()
    {
        return $this->belongsTo(Inscripcion::class);
    }

    public function maestro()
    {
        return $this->belongsTo(Maestro::class);
    }

    /**
     * Acceso directo al estudiante a través de la inscripción
     */
    public function estudiante()
    {
        return $this->hasOneThrough(
            Estudiante::class,
            Inscripcion::class,
            'id',              // FK en inscripciones
            'id',              // FK en estudiantes
            'inscripcion_id',  // FK local en logros_errores
            'estudiante_id'    // FK en inscripciones hacia estudiantes
        );
    }
}
