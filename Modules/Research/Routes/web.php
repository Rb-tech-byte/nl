<?php

use Illuminate\Support\Facades\Route;
use Modules\Research\Http\Controllers\ResearchController;

Route::group(['middleware' => ['web', 'auth'], 'prefix' => 'research', 'as' => 'research.'], function () {
    Route::resource('projects', ResearchController::class);
    // Comments & Files
    Route::post('projects/{id}/comment', [ResearchController::class, 'storeComment'])->name('projects.comment');
    Route::post('projects/{id}/file', [ResearchController::class, 'storeFile'])->name('projects.file');
    Route::get('projects/{id}/download/{fileId}', [ResearchController::class, 'downloadFile'])->name('projects.download');
    
    // Payment
    Route::post('payment/process/{id}', [Modules\Research\Http\Controllers\ResearchPaymentController::class, 'processPesapal'])->name('payment.process');
    Route::get('payment/callback', [Modules\Research\Http\Controllers\ResearchPaymentController::class, 'callback'])->name('payment.pesapal.callback');

    // Library
    Route::get('library', [Modules\Research\Http\Controllers\ResearchFileLibraryController::class, 'index'])->name('library.index');
    Route::get('library/create', [Modules\Research\Http\Controllers\ResearchFileLibraryController::class, 'create'])->name('library.create');
    Route::post('library', [Modules\Research\Http\Controllers\ResearchFileLibraryController::class, 'store'])->name('library.store');
    Route::get('library/{id}/edit', [Modules\Research\Http\Controllers\ResearchFileLibraryController::class, 'edit'])->name('library.edit');
    Route::post('library/{id}', [Modules\Research\Http\Controllers\ResearchFileLibraryController::class, 'update'])->name('library.update'); // Using POST with _method often safer/explicit
    Route::delete('library/{id}', [Modules\Research\Http\Controllers\ResearchFileLibraryController::class, 'destroy'])->name('library.destroy');

    // Shortcut for index
    Route::get('/', [ResearchController::class, 'index'])->name('index');
});
