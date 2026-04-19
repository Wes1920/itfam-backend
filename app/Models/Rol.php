<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Rol extends Model
{
    protected $table = 'roles';

    // La tabla roles no tiene timestamps
    public $timestamps = false;

    protected $fillable = [
        'nombre',
    ];

    // ── Relaciones ──────────────────────────────────────

    public function usuarios()
    {
        return $this->hasMany(Usuario::class);
    }
}
