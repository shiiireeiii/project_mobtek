<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\ApiController;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

Route::post('/register', [ApiController::class, 'register']);
Route::post('/login', [ApiController::class, 'login']);
Route::post('/absensi', [ApiController::class, 'storeAbsen']);
Route::get('/absensi/rekap', [ApiController::class, 'rekapUstadz']);
Route::get('/absensi/rekap/{id}', [ApiController::class, 'rekapSantri']);
