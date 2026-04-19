<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\AreaController;
use App\Http\Controllers\Api\MateriaController;
use App\Http\Controllers\Api\MaestroController;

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

    // Escritura: solo admin
    Route::middleware('role:admin')->group(function () {
        Route::post('/maestros', [MaestroController::class, 'store']);
        Route::put('/maestros/{id}', [MaestroController::class, 'update']);
        Route::delete('/maestros/{id}', [MaestroController::class, 'destroy']);
    });
});
