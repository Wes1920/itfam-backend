<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Usuario;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class AuthController extends Controller
{
    /**
     * POST /api/login
     * Iniciar sesión y obtener un token de acceso.
     *
     * Body: { "email": "...", "password": "..." }
     */
    public function login(Request $request): JsonResponse
    {
        $request->validate([
            'email'    => 'required|email',
            'password' => 'required|string',
        ]);

        $usuario = Usuario::where('email', $request->email)->first();

        if (!$usuario || !Hash::check($request->password, $usuario->password)) {
            return response()->json([
                'message' => 'Credenciales incorrectas.',
            ], 401);
        }

        if (!$usuario->activo) {
            return response()->json([
                'message' => 'Tu cuenta está desactivada. Contacta al administrador.',
            ], 403);
        }

        // Cargar el rol del usuario
        $usuario->load('rol');

        // Crear token con el nombre del dispositivo o "api"
        $token = $usuario->createToken(
            $request->device_name ?? 'api'
        )->plainTextToken;

        return response()->json([
            'message' => 'Inicio de sesión exitoso.',
            'token'   => $token,
            'usuario' => [
                'id'     => $usuario->id,
                'nombre' => $usuario->nombre,
                'email'  => $usuario->email,
                'rol'    => $usuario->rol->nombre,
            ],
        ]);
    }

    /**
     * POST /api/logout
     * Cerrar sesión (revocar el token actual).
     */
    public function logout(Request $request): JsonResponse
    {
        $request->user()->currentAccessToken()->delete();

        return response()->json([
            'message' => 'Sesión cerrada correctamente.',
        ]);
    }

    /**
     * GET /api/me
     * Obtener datos del usuario autenticado.
     */
    public function me(Request $request): JsonResponse
    {
        $usuario = $request->user();
        $usuario->load('rol', 'maestro', 'estudiante');

        $data = [
            'id'     => $usuario->id,
            'nombre' => $usuario->nombre,
            'email'  => $usuario->email,
            'rol'    => $usuario->rol->nombre,
            'activo' => $usuario->activo,
        ];

        // Si es maestro, incluir datos del maestro
        if ($usuario->maestro) {
            $data['maestro'] = [
                'id'              => $usuario->maestro->id,
                'nombre_completo' => $usuario->maestro->nombre_completo,
                'area_id'         => $usuario->maestro->area_id,
                'carga_horaria'   => $usuario->maestro->carga_horaria,
            ];
        }

        // Si es estudiante, incluir datos del estudiante
        if ($usuario->estudiante) {
            $data['estudiante'] = [
                'id'        => $usuario->estudiante->id,
                'apellidos' => $usuario->estudiante->apellidos,
                'nombres'   => $usuario->estudiante->nombres,
                'sexo'      => $usuario->estudiante->sexo,
            ];
        }

        return response()->json([
            'usuario' => $data,
        ]);
    }
}
