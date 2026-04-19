<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\AreaController;
use App\Http\Controllers\Api\MateriaController;
use App\Http\Controllers\Api\MaestroController;
use App\Http\Controllers\Api\CursoController;
use App\Http\Controllers\Api\EstudianteController;
use App\Http\Controllers\Api\InscripcionController;
use App\Http\Controllers\Api\LogroErrorController;
use App\Http\Controllers\Api\MeritoController;
use App\Http\Controllers\Api\ReporteController;

// ============================================================
// RUTAS PÚBLICAS (sin autenticación)
// ============================================================

Route::post('/login', [AuthController::class, 'login']);

// ============================================================
// RUTAS PROTEGIDAS (requieren token Sanctum)
// ============================================================

Route::middleware('auth:sanctum')->group(function () {

    // ── Autenticación ───────────────────────────────────
    Route::post('/logout', [AuthController::class, 'logout']);
    Route::get('/me', [AuthController::class, 'me']);

    // ── Áreas (lectura para todos los autenticados) ─────
    Route::get('/areas', [AreaController::class, 'index']);
    Route::get('/areas/{id}', [AreaController::class, 'show']);

    // ── Materias (lectura para todos los autenticados) ──
    Route::get('/materias', [MateriaController::class, 'index']);

    // ── Maestros ────────────────────────────────────────
    // Lectura: cualquier usuario autenticado
    Route::get('/maestros', [MaestroController::class, 'index']);
    Route::get('/maestros/{id}', [MaestroController::class, 'show']);

    // ── Cursos ──────────────────────────────────────────
    // Lectura: cualquier usuario autenticado
    Route::get('/cursos', [CursoController::class, 'index']);
    Route::get('/cursos/{id}', [CursoController::class, 'show']);

    // ── Estudiantes ─────────────────────────────────────
    // Lectura: cualquier usuario autenticado
    Route::get('/estudiantes', [EstudianteController::class, 'index']);
    Route::get('/estudiantes/{id}', [EstudianteController::class, 'show']);

    // ── Inscripciones ───────────────────────────────────
    // Lectura: cualquier usuario autenticado
    Route::get('/inscripciones', [InscripcionController::class, 'index']);

    // ── Logros y Errores ────────────────────────────────
    // Lectura: cualquier usuario autenticado
    Route::get('/logros-errores', [LogroErrorController::class, 'index']);
    Route::get('/logros-errores/{id}', [LogroErrorController::class, 'show']);

    // ── Méritos ─────────────────────────────────────────
    // Lectura: cualquier usuario autenticado
    Route::get('/meritos', [MeritoController::class, 'index']);
    Route::get('/meritos/ranking', [MeritoController::class, 'ranking']);
    Route::get('/meritos/{id}', [MeritoController::class, 'show']);

    // ────────────────────────────────────────────────────
    // ESCRITURA: maestro + admin
    // ────────────────────────────────────────────────────

    Route::middleware('role:admin,maestro')->group(function () {
        // Logros/Errores: maestros y admin pueden crear y editar
        Route::post('/logros-errores', [LogroErrorController::class, 'store']);
        Route::put('/logros-errores/{id}', [LogroErrorController::class, 'update']);

        
    });

    // ────────────────────────────────────────────────────
    // ESCRITURA: solo admin
    // ────────────────────────────────────────────────────

    Route::middleware('role:admin')->group(function () {
        // Maestros
        Route::post('/maestros', [MaestroController::class, 'store']);
        Route::put('/maestros/{id}', [MaestroController::class, 'update']);
        Route::delete('/maestros/{id}', [MaestroController::class, 'destroy']);

        // Cursos
        Route::post('/cursos', [CursoController::class, 'store']);
        Route::put('/cursos/{id}', [CursoController::class, 'update']);
        Route::delete('/cursos/{id}', [CursoController::class, 'destroy']);

        // Estudiantes
        Route::post('/estudiantes', [EstudianteController::class, 'store']);
        Route::put('/estudiantes/{id}', [EstudianteController::class, 'update']);
        Route::delete('/estudiantes/{id}', [EstudianteController::class, 'destroy']);

        // Inscripciones
        Route::post('/inscripciones', [InscripcionController::class, 'store']);
        Route::put('/inscripciones/{id}', [InscripcionController::class, 'update']);
        Route::delete('/inscripciones/{id}', [InscripcionController::class, 'destroy']);

        // Logros/Errores: solo admin puede eliminar
        Route::delete('/logros-errores/{id}', [LogroErrorController::class, 'destroy']);

        // Méritos
        Route::post('/meritos', [MeritoController::class, 'store']);
        Route::put('/meritos/{id}', [MeritoController::class, 'update']);

        // Reportes
        Route::get('/reportes/matricula', [ReporteController::class, 'matricula']);
        Route::get('/reportes/meritos', [ReporteController::class, 'meritos']);
        
        // Áreas
        Route::post('/areas', [AreaController::class, 'store']);
        Route::put('/areas/{id}', [AreaController::class, 'update']);
        Route::delete('/areas/{id}', [AreaController::class, 'destroy']);

        // Materias
        Route::post('/materias', [MateriaController::class, 'store']);
        Route::put('/materias/{id}', [MateriaController::class, 'update']);
        Route::delete('/materias/{id}', [MateriaController::class, 'destroy']);
    });
});
