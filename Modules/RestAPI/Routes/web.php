<?php

use Illuminate\Support\Facades\Route;
use Modules\RestAPI\Http\Controllers\RestAPIController;
use Modules\RestAPI\Http\Controllers\RestAPISettingController;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/

Route::prefix('restapi')->group(function () {
    Route::get('/', [RestAPIController::class, 'index']);
});

// Admin routes
Route::group(['middleware' => 'auth', 'prefix' => 'account'], function () {

    Route::group(['prefix' => 'settings'], function () {
        Route::get(
            'rest-api-setting/test-push/{platform}',
            [RestAPISettingController::class, 'testPush']
        )->name('rest-api.test_push');
        Route::post(
            'rest-api-setting/send-push',
            [RestAPISettingController::class, 'sendPush']
        )->name('rest-api.send_push');
        Route::resource('rest-api-setting', RestAPISettingController::class, ['only' => ['index', 'update']]);
    });

    // API Documentation Routes
    Route::get('api-documentation', [\Modules\RestAPI\Http\Controllers\ApiDocumentationController::class, 'index'])
        ->name('api-documentation.index');
    Route::post('api-documentation/test', [\Modules\RestAPI\Http\Controllers\ApiDocumentationController::class, 'testEndpoint'])
        ->name('api-documentation.test');

    // API Token Management Routes
    Route::prefix('api-tokens')->group(function () {
        Route::get('/', [\Modules\RestAPI\Http\Controllers\ApiTokenController::class, 'index'])
            ->name('api-tokens.index');
        Route::get('/stats', [\Modules\RestAPI\Http\Controllers\ApiTokenController::class, 'stats'])
            ->name('api-tokens.stats');
        Route::post('/generate', [\Modules\RestAPI\Http\Controllers\ApiTokenController::class, 'generate'])
            ->name('api-tokens.generate');
        Route::delete('/revoke/{tokenId}', [\Modules\RestAPI\Http\Controllers\ApiTokenController::class, 'revoke'])
            ->name('api-tokens.revoke');
        Route::post('/revoke-all', [\Modules\RestAPI\Http\Controllers\ApiTokenController::class, 'revokeAll'])
            ->name('api-tokens.revoke-all');
        Route::post('/generate-for-user', [\Modules\RestAPI\Http\Controllers\ApiTokenController::class, 'generateForUser'])
            ->name('api-tokens.generate-for-user');
        Route::get('/get-users', [\Modules\RestAPI\Http\Controllers\ApiTokenController::class, 'getUsers'])
            ->name('api-tokens.get-users');
    });
});
