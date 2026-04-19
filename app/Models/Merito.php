<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Merito extends Model
{
    protected $table = 'meritos';

    protected $fillable = [
        'inscripcion_id',
        'periodo',
        'puntos_logros',
        'puntos_errores',
    ];

    protected function casts(): array
    {
        return [
            'puntos_logros'  => 'decimal:2',
            'puntos_errores' => 'decimal:2',
            'promedio'       => 'decimal:2',
        ];
    }

    // promedio y nivel son columnas GENERATED en MySQL, no se deben escribir
    // Laravel las lee automáticamente

    // ── Relaciones ──────────────────────────────────────

    public function inscripcion()
    {
        return $this->belongsTo(Inscripcion::class);
    }
}
