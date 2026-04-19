<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Curso;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class CursoController extends Controller
{
    /**
     * GET /api/cursos
     * Listar cursos con filtros opcionales.
     * Filtros: ?grado=6to, ?area_id=1, ?maestro_id=5, ?activo=1
     */
    public function index(Request $request): JsonResponse
    {
        $query = Curso::with([
            'area:id,codigo,nombre',
            'maestro:id,nombre_completo',
        ])->withCount(['inscripciones' => function ($q) {
            $q->where('activo', true);
        }]);

        // Filtrar por grado
        if ($request->has('grado')) {
            $query->where('grado', $request->grado);
        }

        // Filtrar por área
        if ($request->has('area_id')) {
            $query->where('area_id', $request->area_id);
        }

        // Filtrar por maestro
        if ($request->has('maestro_id')) {
            $query->where('maestro_id', $request->maestro_id);
        }

        // Filtrar por estado activo
        if ($request->has('activo')) {
            $query->where('activo', $request->boolean('activo'));
        }

        $cursos = $query->orderBy('grado')->orderBy('seccion')->get();

        // Agregar el accessor nombre_completo a cada curso
        $cursos->each(function ($curso) {
            $curso->append('nombre_completo');
        });

        return response()->json([
            'cursos' => $cursos,
            'total'  => $cursos->count(),
        ]);
    }

    /**
     * GET /api/cursos/{id}
     * Ver detalle de un curso con sus estudiantes inscritos.
     */
    public function show(int $id): JsonResponse
    {
        $curso = Curso::with([
            'area:id,codigo,nombre',
            'maestro:id,nombre_completo,email',
            'inscripciones' => function ($query) {
                $query->where('activo', true)->orderBy('numero_lista');
            },
            'inscripciones.estudiante:id,apellidos,nombres,sexo',
        ])->withCount(['inscripciones' => function ($q) {
            $q->where('activo', true);
        }])->findOrFail($id);

        $curso->append('nombre_completo');

        return response()->json([
            'curso' => $curso,
        ]);
    }

    /**
     * POST /api/cursos
     * Crear un nuevo curso (solo admin).
     */
    public function store(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'grado'      => 'required|string|max:10',
            'seccion'    => 'nullable|string|max:5',
            'area_id'    => 'nullable|exists:areas,id',
            'maestro_id' => 'nullable|exists:maestros,id',
        ]);

        $curso = Curso::create($validated);
        $curso->load('area:id,codigo,nombre', 'maestro:id,nombre_completo');
        $curso->append('nombre_completo');

        return response()->json([
            'message' => 'Curso creado exitosamente.',
            'curso'   => $curso,
        ], 201);
    }

    /**
     * PUT /api/cursos/{id}
     * Actualizar datos de un curso (solo admin).
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $curso = Curso::findOrFail($id);

        $validated = $request->validate([
            'grado'      => 'sometimes|required|string|max:10',
            'seccion'    => 'nullable|string|max:5',
            'area_id'    => 'nullable|exists:areas,id',
            'maestro_id' => 'nullable|exists:maestros,id',
            'activo'     => 'sometimes|boolean',
        ]);

        $curso->update($validated);
        $curso->load('area:id,codigo,nombre', 'maestro:id,nombre_completo');
        $curso->append('nombre_completo');

        return response()->json([
            'message' => 'Curso actualizado exitosamente.',
            'curso'   => $curso,
        ]);
    }

    /**
     * DELETE /api/cursos/{id}
     * Eliminar un curso (solo admin).
     */
    public function destroy(int $id): JsonResponse
    {
        $curso = Curso::findOrFail($id);

        // Verificar si tiene inscripciones activas
        $inscripcionesActivas = $curso->inscripciones()->where('activo', true)->count();
        if ($inscripcionesActivas > 0) {
            return response()->json([
                'message' => 'No se puede eliminar el curso porque tiene inscripciones activas. '
                           . 'Primero da de baja a los estudiantes inscritos.',
                'inscripciones_activas' => $inscripcionesActivas,
            ], 409);
        }

        $curso->delete();

        return response()->json([
            'message' => 'Curso eliminado exitosamente.',
        ]);
    }
}
