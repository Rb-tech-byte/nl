<?php

use Illuminate\Support\Facades\Route;
use Modules\Customtables\Http\Controllers\CustomTablesController;

Route::get('settings', [CustomTablesController::class, 'index'])->name('settings');
Route::any('settings/update', [CustomTablesController::class, 'store'])->name('settings.store');
