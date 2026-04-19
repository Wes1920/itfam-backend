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
     */
    public function index(Request $request): JsonResponse
    {
        $query = Materia::with('area:id,codigo,nombre');

        if ($request->has('area_id')) {
            $query->where('area_id', $request->area_id);
        }

        if ($request->tipo === 'general') {
            $query->whereNull('area_id');
        } elseif ($request->tipo === 'tecnica') {
            $query->whereNotNull('area_id');
        }

        return response()->json([
            'materias' => $query->orderBy('nombre')->get(),
        ]);
    }

    /**
     * POST /api/materias
     */
    public function store(Request $request): JsonResponse
    {
        $request->validate([
            'nombre'  => 'required|string|max:100',
            'area_id' => 'nullable|integer|exists:areas,id',
        ]);

        $materia = Materia::create([
            'nombre'  => $request->nombre,
            'area_id' => $request->area_id,
        ]);

        return response()->json(['message' => 'Materia creada', 'materia' => $materia], 201);
    }

    /**
     * PUT /api/materias/{id}
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $materia = Materia::findOrFail($id);

        $request->validate([
            'nombre'  => 'required|string|max:100',
            'area_id' => 'nullable|integer|exists:areas,id',
        ]);

        $materia->update([
            'nombre'  => $request->nombre,
            'area_id' => $request->area_id,
        ]);

        return response()->json(['message' => 'Materia actualizada', 'materia' => $materia]);
    }

    /**
     * DELETE /api/materias/{id}
     */
    public function destroy(int $id): JsonResponse
    {
        Materia::findOrFail($id)->delete();

        return response()->json(['message' => 'Materia eliminada']);
    }
}