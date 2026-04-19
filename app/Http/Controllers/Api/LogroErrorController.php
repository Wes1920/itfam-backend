<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Inscripcion;
use App\Models\LogroError;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class LogroErrorController extends Controller
{
    /**
     * GET /api/logros-errores
     * Listar registros de logros/errores con filtros.
     * Filtros: ?inscripcion_id=, ?maestro_id=, ?tipo=logro|error, ?fecha_desde=, ?fecha_hasta=
     */
    public function index(Request $request): JsonResponse
    {
        $query = LogroError::with([
            'inscripcion.estudiante:id,apellidos,nombres',
            'inscripcion.curso:id,grado,seccion,area_id',
            'inscripcion.curso.area:id,codigo,nombre',
            'maestro:id,nombre_completo',
        ]);

        // Filtrar por inscripción
        if ($request->has('inscripcion_id')) {
            $query->where('inscripcion_id', $request->inscripcion_id);
        }

        // Filtrar por maestro
        if ($request->has('maestro_id')) {
            $query->where('maestro_id', $request->maestro_id);
        }

        // Filtrar por tipo (logro o error)
        if ($request->has('tipo')) {
            $query->where('tipo', $request->tipo);
        }

        // Filtrar por rango de fechas
        if ($request->has('fecha_desde')) {
            $query->where('fecha', '>=', $request->fecha_desde);
        }
        if ($request->has('fecha_hasta')) {
            $query->where('fecha', '<=', $request->fecha_hasta);
        }

        // Si el usuario es maestro, mostrar solo los de sus cursos
        $usuario = $request->user();
        if ($usuario->esMaestro() && $usuario->maestro_id) {
            $query->where('maestro_id', $usuario->maestro_id);
        }

        $registros = $query->orderByDesc('fecha')->get();

        return response()->json([
            'logros_errores' => $registros,
            'total'          => $registros->count(),
        ]);
    }

    /**
     * GET /api/logros-errores/{id}
     * Ver detalle de un registro de logro/error.
     */
    public function show(int $id): JsonResponse
    {
        $registro = LogroError::with([
            'inscripcion.estudiante:id,apellidos,nombres,sexo',
            'inscripcion.curso:id,grado,seccion,area_id',
            'inscripcion.curso.area:id,codigo,nombre',
            'maestro:id,nombre_completo,email',
        ])->findOrFail($id);

        return response()->json([
            'logro_error' => $registro,
        ]);
    }

    /**
     * POST /api/logros-errores
     * Registrar un logro o error (maestro o admin).
     * Si el usuario es maestro, solo puede registrar en sus propios cursos
     * y el maestro_id se asigna automáticamente.
     */
    public function store(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'inscripcion_id'    => 'required|exists:inscripciones,id',
            'tipo'              => 'required|in:logro,error',
            'descripcion'       => 'required|string|max:500',
            'accion_correctiva' => 'nullable|string|max:500',
            'fecha'             => 'required|date',
        ]);

        $usuario = $request->user();

        // Determinar el maestro_id
        if ($usuario->esMaestro() && $usuario->maestro_id) {
            // Verificar que la inscripción pertenece a un curso del maestro
            $inscripcion = Inscripcion::with('curso')->findOrFail($validated['inscripcion_id']);

            if ($inscripcion->curso->maestro_id !== $usuario->maestro_id) {
                return response()->json([
                    'message' => 'No puedes registrar logros/errores en cursos que no te pertenecen.',
                ], 403);
            }

            $validated['maestro_id'] = $usuario->maestro_id;
        } else {
            // Admin puede especificar cualquier maestro
            $request->validate([
                'maestro_id' => 'required|exists:maestros,id',
            ]);
            $validated['maestro_id'] = $request->maestro_id;
        }

        $registro = LogroError::create($validated);
        $registro->load(
            'inscripcion.estudiante:id,apellidos,nombres',
            'inscripcion.curso:id,grado,seccion',
            'maestro:id,nombre_completo'
        );

        return response()->json([
            'message'     => ucfirst($validated['tipo']) . ' registrado exitosamente.',
            'logro_error' => $registro,
        ], 201);
    }

    /**
     * PUT /api/logros-errores/{id}
     * Editar un registro (maestro solo los suyos, admin cualquiera).
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $registro = LogroError::findOrFail($id);
        $usuario  = $request->user();

        // Si es maestro, solo puede editar los suyos
        if ($usuario->esMaestro() && $registro->maestro_id !== $usuario->maestro_id) {
            return response()->json([
                'message' => 'Solo puedes editar los registros que tú creaste.',
            ], 403);
        }

        $validated = $request->validate([
            'tipo'              => 'sometimes|in:logro,error',
            'descripcion'       => 'sometimes|required|string|max:500',
            'accion_correctiva' => 'nullable|string|max:500',
            'fecha'             => 'sometimes|date',
        ]);

        $registro->update($validated);
        $registro->load(
            'inscripcion.estudiante:id,apellidos,nombres',
            'maestro:id,nombre_completo'
        );

        return response()->json([
            'message'     => 'Registro actualizado exitosamente.',
            'logro_error' => $registro,
        ]);
    }

    /**
     * DELETE /api/logros-errores/{id}
     * Eliminar un registro (solo admin).
     */
    public function destroy(int $id): JsonResponse
    {
        $registro = LogroError::findOrFail($id);
        $registro->delete();

        return response()->json([
            'message' => 'Registro eliminado exitosamente.',
        ]);
    }
}
