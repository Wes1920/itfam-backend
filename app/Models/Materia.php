<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Materia extends Model
{
    protected $table = 'materias';

    // Solo tiene created_at, no updated_at
    const UPDATED_AT = null;

    protected $fillable = [
        'nombre',
        'area_id',
    ];

    // ── Relaciones ──────────────────────────────────────

    public function area()
    {
        return $this->belongsTo(Area::class);
    }
}
