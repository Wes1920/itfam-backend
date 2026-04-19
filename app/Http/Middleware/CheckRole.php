<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class CheckRole
{
    /**
     * Verificar que el usuario autenticado tenga uno de los roles permitidos.
     *
     * Uso en rutas:
     *   ->middleware('role:admin')
     *   ->middleware('role:admin,maestro')
     */
    public function handle(Request $request, Closure $next, string ...$roles): Response
    {
        $usuario = $request->user();

        if (!$usuario || !$usuario->rol) {
            return response()->json([
                'message' => 'No autorizado.',
            ], 403);
        }

        if (!in_array($usuario->rol->nombre, $roles)) {
            return response()->json([
                'message' => 'No tienes permisos para realizar esta acción.',
                'rol_requerido' => $roles,
                'tu_rol' => $usuario->rol->nombre,
            ], 403);
        }

        return $next($request);
    }
}
