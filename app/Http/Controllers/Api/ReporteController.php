<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Curso;
use App\Models\Merito;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class ReporteController extends Controller
{
    /**
     * GET /api/reportes/matricula
     * Resumen de matrícula: total de estudiantes por curso, grado y área.
     * Filtros opcionales: ?anio_escolar=2025-2026
     */
    public function matricula(Request $request): JsonResponse
    {
        $anioEscolar = $request->anio_escolar;

        // Resumen por curso
        $cursos = Curso::with(['area:id,codigo,nombre', 'maestro:id,nombre_completo'])
            ->withCount(['inscripciones as total_inscritos' => function ($q) use ($anioEscolar) {
                $q->where('activo', true);
                if ($anioEscolar) {
                    $q->where('anio_escolar', $anioEscolar);
                }
            }])
            ->where('activo', true)
            ->orderBy('grado')
            ->orderBy('seccion')
            ->get();

        $cursos->each(function ($curso) {
            $curso->append('nombre_completo');
        });

        // Resumen por grado
        $porGrado = $cursos->groupBy('grado')->map(function ($grupo, $grado) {
            return [
                'grado'    => $grado,
                'cursos'   => $grupo->count(),
                'inscritos' => $grupo->sum('total_inscritos'),
            ];
        })->values();

        // Resumen por área
        $porArea = $cursos->groupBy(function ($curso) {
            return $curso->area?->nombre ?? 'Sin área';
        })->map(function ($grupo, $area) {
            return [
                'area'      => $area,
                'cursos'    => $grupo->count(),
                'inscritos' => $grupo->sum('total_inscritos'),
            ];
        })->values();

        return response()->json([
            'matricula' => [
                'total_cursos'      => $cursos->count(),
                'total_inscritos'   => $cursos->sum('total_inscritos'),
                'por_grado'         => $porGrado,
                'por_area'          => $porArea,
                'detalle_cursos'    => $cursos,
            ],
        ]);
    }

    /**
     * GET /api/reportes/meritos
     * Reporte de méritos: promedios por curso/período, mejores y peores.
     * Filtros: ?periodo=1, ?curso_id=2
     */
    public function meritos(Request $request): JsonResponse
    {
        $query = Merito::with([
            'inscripcion.estudiante:id,apellidos,nombres',
            'inscripcion.curso:id,grado,seccion,area_id',
            'inscripcion.curso.area:id,codigo,nombre',
        ]);

        if ($request->has('periodo')) {
            $query->where('periodo', $request->periodo);
        }

        if ($request->has('curso_id')) {
            $query->whereHas('inscripcion', function ($q) use ($request) {
                $q->where('curso_id', $request->curso_id);
            });
        }

        $meritos = $query->get();

        // Estadísticas generales
        $promedioGeneral  = $meritos->avg('promedio');
        $totalLogros      = $meritos->sum('puntos_logros');
        $totalErrores     = $meritos->sum('puntos_errores');

        // Top 5 mejores
        $mejores = $meritos->sortByDesc('promedio')->take(5)->values();

        // Top 5 con más errores
        $masErrores = $meritos->sortByDesc('puntos_errores')->take(5)->values();

        // Promedios por curso
        $porCurso = $meritos->groupBy(function ($merito) {
            $curso = $merito->inscripcion?->curso;
            return $curso ? $curso->grado . ' ' . $curso->seccion : 'Sin curso';
        })->map(function ($grupo, $curso) {
            return [
                'curso'            => $curso,
                'cantidad'         => $grupo->count(),
                'promedio'         => round($grupo->avg('promedio'), 2),
                'total_logros'     => round($grupo->sum('puntos_logros'), 2),
                'total_errores'    => round($grupo->sum('puntos_errores'), 2),
            ];
        })->values();

        return response()->json([
            'reporte_meritos' => [
                'total_registros'  => $meritos->count(),
                'promedio_general' => round($promedioGeneral, 2),
                'total_logros'     => round($totalLogros, 2),
                'total_errores'    => round($totalErrores, 2),
                'mejores_5'        => $mejores,
                'mas_errores_5'    => $masErrores,
                'por_curso'        => $porCurso,
            ],
        ]);
    }
}
