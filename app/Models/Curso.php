<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Curso extends Model
{
    protected $table = 'cursos';

    protected $fillable = [
        'grado',
        'seccion',
        'area_id',
        'maestro_id',
        'activo',
    ];

    protected function casts(): array
    {
        return [
            'activo' => 'boolean',
        ];
    }

    // ── Accessors ───────────────────────────────────────

    /**
     * Nombre descriptivo del curso (ej: "6to B - DAAI")
     */
    public function getNombreCompletoAttribute(): string
    {
        $nombre = $this->grado;
        if ($this->seccion) {
            $nombre .= ' ' . $this->seccion;
        }
        if ($this->relationLoaded('area') && $this->area) {
            $nombre .= ' - ' . $this->area->codigo;
        }
        return $nombre;
    }

    // ── Relaciones ──────────────────────────────────────

    public function area()
    {
        return $this->belongsTo(Area::class);
    }

    public function maestro()
    {
        return $this->belongsTo(Maestro::class);
    }

    public function inscripciones()
    {
        return $this->hasMany(Inscripcion::class);
    }

    public function estudiantes()
    {
        return $this->belongsToMany(Estudiante::class, 'inscripciones')
                    ->withPivot('anio_escolar', 'numero_lista', 'activo')
                    ->withTimestamps();
    }
}
