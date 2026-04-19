<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Materia;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class MateriaController extends Controller
{
    /**
     * GET /api/materias
     * Listar todas las materias.
     * Filtros opcionales: ?area_id=1, ?tipo=general|tecnica
     */
    public function index(Request $request): JsonResponse
    {
        $query = Materia::with('area:id,codigo,nombre');

        // Filtrar por área
        if ($request->has('area_id')) {
            $query->where('area_id', $request->area_id);
        }

        // Filtrar por tipo (general = sin área, técnica = con área)
        if ($request->tipo === 'general') {
            $query->whereNull('area_id');
        } elseif ($request->tipo === 'tecnica') {
            $query->whereNotNull('area_id');
        }

        $materias = $query->orderBy('nombre')->get();

        return response()->json([
            'materias' => $materias,
        ]);
    }
}
