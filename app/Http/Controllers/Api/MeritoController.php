<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Inscripcion;
use App\Models\Merito;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class MeritoController extends Controller
{
    /**
     * GET /api/meritos
     * Listar méritos con filtros opcionales.
     * Filtros: ?curso_id=1, ?periodo=1, ?inscripcion_id=5
     */
    public function index(Request $request): JsonResponse
    {
        $query = Merito::with([
            'inscripcion.estudiante:id,apellidos,nombres',
            'inscripcion.curso:id,grado,seccion,area_id',
            'inscripcion.curso.area:id,codigo,nombre',
        ]);

        // Filtrar por inscripción
        if ($request->has('inscripcion_id')) {
            $query->where('inscripcion_id', $request->inscripcion_id);
        }

        // Filtrar por período
        if ($request->has('periodo')) {
            $query->where('periodo', $request->periodo);
        }

        // Filtrar por curso (a través de inscripciones)
        if ($request->has('curso_id')) {
            $query->whereHas('inscripcion', function ($q) use ($request) {
                $q->where('curso_id', $request->curso_id);
            });
        }

        $meritos = $query->orderByDesc('promedio')->get();

        return response()->json([
            'meritos' => $meritos,
            'total'   => $meritos->count(),
        ]);
    }

    /**
     * GET /api/meritos/ranking
     * Ranking de estudiantes por período y/o curso.
     * Filtros: ?periodo=1, ?curso_id=2, ?limite=10
     */
    public function ranking(Request $request): JsonResponse
    {
        $query = Merito::with([
            'inscripcion.estudiante:id,apellidos,nombres',
            'inscripcion.curso:id,grado,seccion,area_id',
            'inscripcion.curso.area:id,codigo,nombre',
        ]);

        // Filtrar por período (obligatorio para el ranking)
        if ($request->has('periodo')) {
            $query->where('periodo', $request->periodo);
        }

        // Filtrar por curso
        if ($request->has('curso_id')) {
            $query->whereHas('inscripcion', function ($q) use ($request) {
                $q->where('curso_id', $request->curso_id);
            });
        }

        $limite = $request->integer('limite', 50);

        $ranking = $query->orderByDesc('promedio')
                         ->limit($limite)
                         ->get();

        // Agregar posición en el ranking
        $ranking->each(function ($merito, $index) {
            $merito->posicion = $index + 1;
        });

        return response()->json([
            'ranking' => $ranking,
            'total'   => $ranking->count(),
        ]);
    }

    /**
     * GET /api/meritos/{id}
     * Ver detalle de un mérito con info del estudiante.
     */
    public function show(int $id): JsonResponse
    {
        $merito = Merito::with([
            'inscripcion.estudiante:id,apellidos,nombres,sexo',
            'inscripcion.curso:id,grado,seccion,area_id',
            'inscripcion.curso.area:id,codigo,nombre',
        ])->findOrFail($id);

        return response()->json([
            'merito' => $merito,
        ]);
    }

    /**
     * POST /api/meritos
     * Crear un mérito para un estudiante en un período (solo admin).
     * Verifica que no exista duplicado.
     */
    public function store(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'inscripcion_id' => 'required|exists:inscripciones,id',
            'periodo'        => 'required|integer|min:1|max:4',
            'puntos_logros'  => 'required|numeric|min:0',
            'puntos_errores' => 'required|numeric|min:0',
        ]);

        // Verificar que no exista ya un mérito para esa inscripción + período
        $existe = Merito::where('inscripcion_id', $validated['inscripcion_id'])
            ->where('periodo', $validated['periodo'])
            ->exists();

        if ($existe) {
            return response()->json([
                'message' => 'Ya existe un mérito registrado para esta inscripción en el período indicado.',
            ], 409);
        }

        $merito = Merito::create($validated);
        $merito->load(
            'inscripcion.estudiante:id,apellidos,nombres',
            'inscripcion.curso:id,grado,seccion'
        );

        // Refrescar para obtener los campos GENERATED (promedio, nivel)
        $merito->refresh();

        return response()->json([
            'message' => 'Mérito registrado exitosamente.',
            'merito'  => $merito,
        ], 201);
    }

    /**
     * PUT /api/meritos/{id}
     * Editar puntos de un mérito (solo admin).
     */
    public function update(Request $request, int $id): JsonResponse
    {
        $merito = Merito::findOrFail($id);

        $validated = $request->validate([
            'puntos_logros'  => 'sometimes|numeric|min:0',
            'puntos_errores' => 'sometimes|numeric|min:0',
        ]);

        $merito->update($validated);

        // Refrescar para obtener los campos GENERATED actualizados
        $merito->refresh();
        $merito->load(
            'inscripcion.estudiante:id,apellidos,nombres',
            'inscripcion.curso:id,grado,seccion'
        );

        return response()->json([
            'message' => 'Mérito actualizado exitosamente.',
            'merito'  => $merito,
        ]);
    }
}
