<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Estudiante;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class EstudianteController extends Controller
{
    /**
     * GET /api/estudiantes
     * Listar estudiantes con filtros opcionales.
     * Filtros: ?curso_id=1, ?buscar=apellido, ?activo=1, ?sexo=M
     */
    public function index(Request $request): JsonResponse
    {
        $query = Estudiante::query();

        // Filtrar por curso (a través de inscripciones)
        if ($request->has('curso_id')) {
            $query->whereHas('inscripciones', function ($q) use ($request) {
                $q->where('curso_id', $request->curso_id)
                  ->where('activo', true);
            });
        }

        // Buscar por nombre o apellido
        if ($request->has('buscar')) {
            $buscar = $request->buscar;
            $query->where(function ($q) use ($buscar) {
                $q->where('apellidos', 'LIKE', '%' . $buscar . '%')
                  ->orWhere('nombres', 'LIKE', '%' . $buscar . '%');
            });
        }

        // Filtrar por estado activo
        if ($request->has('activo')) {
            $query->where('activo', $request->boolean('activo'));
        }

        // Filtrar por sexo
        if ($request->has('sexo')) {
            $query->where('sexo', $request->sexo);
        }

        $estudiantes = $query->orderBy('apellidos')->orderBy('nombres')->get();

        return response()->json([
            'estudiantes' => $estudiantes,
            'total'       => $estudiantes->count(),
        ]);
    }

    /**
     * GET /api/estudiantes/{id}
     * Ver perfil completo del estudiante: inscripciones, logros/errores recientes, méritos.
     */
    public function show(int $id): JsonResponse
    {
        $estudiante = Estudiante::with([
            // Inscripciones activas con el curso y área
            'inscripciones' => function ($query) {
                $query->orderByDesc('anio_escolar');
            },
            'inscripciones.curso:id,grado,seccion,area_id',
            'inscripciones.curso.area:id,codigo,nombre',
            // Últimos 10 logros/errores
            'inscripciones.logrosErrores' => function ($query) {
                $query->orderByDesc('fecha')->limit(10);
            },
            'inscripciones.logrosErrores.maestro:id,nombre_completo',
            // Méritos
            'inscripciones.meritos',
        ])->findOrFail($id);

        return response()->json([
            'estudiante' => $estudiante,
        ]);
    }

    /**
     * POST /api/estudiantes
     * Crear un nuevo estudiante (solo admin).
     */
    public function store(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'apellidos'  => 'required|string|max:100',
            'nombres'    => 'required|string|max:100',
            'sexo'       => 'required|in:M,F',
            'nacimiento' => 'nullable|date',
        ]);

        $estudiante = Estudiante::create($validated);

        return response()->json([
            'message'    => 'Estudiante creado exitosamente.',
            'estudiante' => $estudiante,
        ], 201);
    }

    /**
     * PUT /api/estudiantes/{id}
     * Actualizar datos de un estudiante (solo admin).
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $estudiante = Estudiante::findOrFail($id);

        $validated = $request->validate([
            'apellidos'  => 'sometimes|required|string|max:100',
            'nombres'    => 'sometimes|required|string|max:100',
            'sexo'       => 'sometimes|in:M,F',
            'nacimiento' => 'nullable|date',
            'activo'     => 'sometimes|boolean',
        ]);

        $estudiante->update($validated);

        return response()->json([
            'message'    => 'Estudiante actualizado exitosamente.',
            'estudiante' => $estudiante,
        ]);
    }

    /**
     * DELETE /api/estudiantes/{id}
     * Eliminar un estudiante (solo admin).
     */
    public function destroy(int $id): JsonResponse
    {
        $estudiante = Estudiante::findOrFail($id);

        // Verificar si tiene inscripciones
        $totalInscripciones = $estudiante->inscripciones()->count();
        if ($totalInscripciones > 0) {
            return response()->json([
                'message' => 'No se puede eliminar el estudiante porque tiene inscripciones registradas. '
                           . 'Primero elimina sus inscripciones.',
                'inscripciones' => $totalInscripciones,
            ], 409);
        }

        $estudiante->delete();

        return response()->json([
            'message' => 'Estudiante eliminado exitosamente.',
        ]);
    }
}
