<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Maestro;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class MaestroController extends Controller
{
    /**
     * GET /api/maestros
     * Listar maestros con filtros opcionales.
     * Filtros: ?area_id=1, ?activo=1, ?buscar=nombre
     */
    public function index(Request $request): JsonResponse
    {
        $query = Maestro::with('area:id,codigo,nombre');

        // Filtrar por área
        if ($request->has('area_id')) {
            $query->where('area_id', $request->area_id);
        }

        // Filtrar por estado activo
        if ($request->has('activo')) {
            $query->where('activo', $request->boolean('activo'));
        }

        // Buscar por nombre
        if ($request->has('buscar')) {
            $query->where('nombre_completo', 'LIKE', '%' . $request->buscar . '%');
        }

        $maestros = $query->orderBy('nombre_completo')->get();

        return response()->json([
            'maestros' => $maestros,
            'total'    => $maestros->count(),
        ]);
    }

    /**
     * GET /api/maestros/{id}
     * Ver detalle de un maestro con sus cursos asignados.
     */
    public function show(int $id): JsonResponse
    {
        $maestro = Maestro::with([
            'area:id,codigo,nombre',
            'cursos' => function ($query) {
                $query->orderBy('grado')->orderBy('seccion');
            },
            'cursos.area:id,codigo,nombre',
        ])->findOrFail($id);

        // Contar estudiantes totales del maestro (a través de cursos)
        $totalEstudiantes = $maestro->cursos->sum(function ($curso) {
            return $curso->inscripciones()->where('activo', true)->count();
        });

        return response()->json([
            'maestro'           => $maestro,
            'total_estudiantes' => $totalEstudiantes,
        ]);
    }

    /**
     * POST /api/maestros
     * Crear un nuevo maestro (solo admin).
     */
    public function store(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'nombre_completo' => 'required|string|max:150',
            'email'           => 'nullable|email|max:100',
            'area_id'         => 'nullable|exists:areas,id',
            'carga_horaria'   => 'nullable|string|max:20',
        ]);

        $maestro = Maestro::create($validated);
        $maestro->load('area:id,codigo,nombre');

        return response()->json([
            'message' => 'Maestro creado exitosamente.',
            'maestro' => $maestro,
        ], 201);
    }

    /**
     * PUT /api/maestros/{id}
     * Actualizar datos de un maestro (solo admin).
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $maestro = Maestro::findOrFail($id);

        $validated = $request->validate([
            'nombre_completo' => 'sometimes|required|string|max:150',
            'email'           => 'nullable|email|max:100',
            'area_id'         => 'nullable|exists:areas,id',
            'carga_horaria'   => 'nullable|string|max:20',
            'activo'          => 'sometimes|boolean',
        ]);

        $maestro->update($validated);
        $maestro->load('area:id,codigo,nombre');

        return response()->json([
            'message' => 'Maestro actualizado exitosamente.',
            'maestro' => $maestro,
        ]);
    }

    /**
     * DELETE /api/maestros/{id}
     * Eliminar un maestro (solo admin).
     */
    public function destroy(int $id): JsonResponse
    {
        $maestro = Maestro::findOrFail($id);

        // Verificar si tiene cursos asignados
        if ($maestro->cursos()->count() > 0) {
            return response()->json([
                'message' => 'No se puede eliminar el maestro porque tiene cursos asignados. '
                           . 'Primero reasigna o elimina sus cursos.',
                'cursos_asignados' => $maestro->cursos()->count(),
            ], 409);
        }

        $maestro->delete();

        return response()->json([
            'message' => 'Maestro eliminado exitosamente.',
        ]);
    }
}
