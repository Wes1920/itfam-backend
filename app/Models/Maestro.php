<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Maestro extends Model
{
    protected $table = 'maestros';

    protected $fillable = [
        'nombre_completo',
        'email',
        'area_id',
        'carga_horaria',
        'activo',
    ];

    protected function casts(): array
    {
        return [
            'activo' => 'boolean',
        ];
    }

    // ── Relaciones ──────────────────────────────────────

    public function area()
    {
        return $this->belongsTo(Area::class);
    }

    public function cursos()
    {
        return $this->hasMany(Curso::class);
    }

    public function logrosErrores()
    {
        return $this->hasMany(LogroError::class);
    }

    public function usuario()
    {
        return $this->hasOne(Usuario::class);
    }
}
