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
     */
    public function index(): JsonResponse
    {
        $areas = Area::withCount('cursos', 'maestros')
            ->orderBy('nombre')
            ->get();

        return response()->json(['areas' => $areas]);
    }

    /**
     * GET /api/areas/{id}
     */
    public function show(int $id): JsonResponse
    {
        $area = Area::with([
            'cursos' => fn($q) => $q->orderBy('grado')->orderBy('seccion'),
            'cursos.maestro:id,nombre_completo',
            'maestros:id,nombre_completo,email,carga_horaria,area_id',
            'materias:id,nombre,area_id',
        ])->withCount('cursos', 'maestros')->findOrFail($id);

        return response()->json(['area' => $area]);
    }

    /**
     * POST /api/areas
     */
    public function store(Request $request): JsonResponse
    {
        $request->validate([
            'codigo'      => 'required|string|max:10|unique:areas,codigo',
            'nombre'      => 'required|string|max:100',
            'descripcion' => 'nullable|string|max:255',
        ]);

        $area = Area::create([
            'codigo'      => strtoupper($request->codigo),
            'nombre'      => $request->nombre,
            'descripcion' => $request->descripcion,
        ]);

        return response()->json(['message' => 'Área creada', 'area' => $area], 201);
    }

    /**
     * PUT /api/areas/{id}
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $area = Area::findOrFail($id);

        $request->validate([
            'nombre'      => 'required|string|max:100',
            'descripcion' => 'nullable|string|max:255',
        ]);

        $area->update([
            'nombre'      => $request->nombre,
            'descripcion' => $request->descripcion,
        ]);

        return response()->json(['message' => 'Área actualizada', 'area' => $area]);
    }

    /**
     * DELETE /api/areas/{id}
     */
    public function destroy(int $id): JsonResponse
    {
        Area::findOrFail($id)->delete();

        return response()->json(['message' => 'Área eliminada']);
    }
}