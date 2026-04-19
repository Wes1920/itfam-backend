<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Inscripcion;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class InscripcionController extends Controller
{
    /**
     * GET /api/inscripciones
     * Listar inscripciones con filtros opcionales.
     * Filtros: ?curso_id=1, ?estudiante_id=5, ?anio_escolar=2025-2026, ?activo=1
     */
    public function index(Request $request): JsonResponse
    {
        $query = Inscripcion::with([
            'estudiante:id,apellidos,nombres,sexo',
            'curso:id,grado,seccion,area_id',
            'curso.area:id,codigo,nombre',
        ]);

        // Filtrar por curso
        if ($request->has('curso_id')) {
            $query->where('curso_id', $request->curso_id);
        }

        // Filtrar por estudiante
        if ($request->has('estudiante_id')) {
            $query->where('estudiante_id', $request->estudiante_id);
        }

        // Filtrar por año escolar
        if ($request->has('anio_escolar')) {
            $query->where('anio_escolar', $request->anio_escolar);
        }

        // Filtrar por estado activo
        if ($request->has('activo')) {
            $query->where('activo', $request->boolean('activo'));
        }

        $inscripciones = $query->orderByDesc('anio_escolar')
                               ->orderBy('numero_lista')
                               ->get();

        return response()->json([
            'inscripciones' => $inscripciones,
            'total'         => $inscripciones->count(),
        ]);
    }

    /**
     * POST /api/inscripciones
     * Inscribir un estudiante en un curso (solo admin).
     * Valida que no exista duplicado activo.
     */
    public function store(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'estudiante_id' => 'required|exists:estudiantes,id',
            'curso_id'      => 'required|exists:cursos,id',
            'anio_escolar'  => 'required|string|max:20',
            'numero_lista'  => 'nullable|integer|min:1',
        ]);

        // Verificar que no exista una inscripción activa duplicada
        $existe = Inscripcion::where('estudiante_id', $validated['estudiante_id'])
            ->where('curso_id', $validated['curso_id'])
            ->where('anio_escolar', $validated['anio_escolar'])
            ->where('activo', true)
            ->exists();

        if ($existe) {
            return response()->json([
                'message' => 'El estudiante ya está inscrito en este curso para el año escolar indicado.',
            ], 409);
        }

        $inscripcion = Inscripcion::create($validated);
        $inscripcion->load(
            'estudiante:id,apellidos,nombres',
            'curso:id,grado,seccion,area_id',
            'curso.area:id,codigo,nombre'
        );

        return response()->json([
            'message'     => 'Inscripción registrada exitosamente.',
            'inscripcion' => $inscripcion,
        ], 201);
    }

    /**
     * PUT /api/inscripciones/{id}
     * Modificar una inscripción (solo admin).
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $inscripcion = Inscripcion::findOrFail($id);

        $validated = $request->validate([
            'numero_lista' => 'nullable|integer|min:1',
            'activo'       => 'sometimes|boolean',
        ]);

        $inscripcion->update($validated);
        $inscripcion->load(
            'estudiante:id,apellidos,nombres',
            'curso:id,grado,seccion,area_id'
        );

        return response()->json([
            'message'     => 'Inscripción actualizada exitosamente.',
            'inscripcion' => $inscripcion,
        ]);
    }

    /**
     * DELETE /api/inscripciones/{id}
     * Eliminar una inscripción (solo admin).
     * Solo si no tiene logros/errores ni méritos asociados.
     */
    public function destroy(int $id): JsonResponse
    {
        $inscripcion = Inscripcion::findOrFail($id);

        // Verificar dependencias
        $totalLogros  = $inscripcion->logrosErrores()->count();
        $totalMeritos = $inscripcion->meritos()->count();

        if ($totalLogros > 0 || $totalMeritos > 0) {
            return response()->json([
                'message' => 'No se puede eliminar la inscripción porque tiene registros asociados.',
                'logros_errores' => $totalLogros,
                'meritos'        => $totalMeritos,
            ], 409);
        }

        $inscripcion->delete();

        return response()->json([
            'message' => 'Inscripción eliminada exitosamente.',
        ]);
    }
}
