<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Area extends Model
{
    protected $table = 'areas';

    protected $fillable = [
        'codigo',
        'nombre',
        'descripcion',
    ];

    // ── Relaciones ──────────────────────────────────────

    public function materias()
    {
        return $this->hasMany(Materia::class);
    }

    public function maestros()
    {
        return $this->hasMany(Maestro::class);
    }

    public function cursos()
    {
        return $this->hasMany(Curso::class);
    }
}
