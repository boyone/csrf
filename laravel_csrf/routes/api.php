<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::middleware(['auth:sanctum'])->get('/user', function (Request $request) {
    return $request->user();
});

Route::get('/hello', function () {
    $encryptedCookie = encrypt('hello');
    $decryptedCookie = decrypt($encryptedCookie);
    return response()->json(['message' => 'Hello, World!', 'decryptedCookie' => $decryptedCookie]); //->cookie('custom', $encryptedCookie, 60, '/', null, false, true);
});

Route::middleware(['auth:sanctum'])->post('/hello/{name}', function ($name) {
    return response()->json(['message' => "Hello, $name!"])->cookie('custom', 'hello', 60, '/', null, false, true);
});



