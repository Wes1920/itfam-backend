<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Area;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class AreaController extends Controller
{
    /**
     * GET /api/areas
     * Listar todas las áreas/especialidades del instituto.
     */
    public function index(): JsonResponse
    {
        $areas = Area::withCount('cursos', 'maestros')
            ->orderBy('nombre')
            ->get();

        return response()->json([
            'areas' => $areas,
        ]);
    }

    /**
     * GET /api/areas/{id}
     * Ver detalle de un área con sus cursos, maestros y materias.
     */
    public function show(int $id): JsonResponse
    {
        $area = Area::with([
            'cursos' => function ($query) {
                $query->orderBy('grado')->orderBy('seccion');
            },
            'cursos.maestro:id,nombre_completo',
            'maestros:id,nombre_completo,email,carga_horaria,area_id',
            'materias:id,nombre,area_id',
        ])->withCount('cursos', 'maestros')->findOrFail($id);

        return response()->json([
            'area' => $area,
        ]);
    }
}
