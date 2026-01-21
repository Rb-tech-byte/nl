<?php

use Illuminate\Support\Facades\Route;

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

// Admin Routes (Already prefixed with 'customforms' and 'customforms.' by ServiceProvider)
Route::group(['middleware' => ['auth']], function () {
    Route::get('/', 'CustomFormsController@index')->name('index');
    Route::get('/create', 'CustomFormsController@create')->name('create');
    Route::post('/store', 'CustomFormsController@store')->name('store');
    Route::get('/store', function() { return redirect()->route('customforms.create'); });
    Route::get('/{id}/edit', 'CustomFormsController@edit')->name('edit');
    Route::put('/{id}', 'CustomFormsController@update')->name('update');
    Route::delete('/{id}', 'CustomFormsController@destroy')->name('destroy');
    Route::get('/{id}/submissions', 'CustomFormsController@submissions')->name('submissions');
    Route::delete('/submissions/{id}', 'CustomFormsController@deleteSubmission')->name('delete-submission');
});

// Public Routes (Already prefixed with 'customforms')
Route::group(['prefix' => 'public', 'as' => 'public.'], function () {
    Route::get('/{token}', 'CustomFormPublicController@publicView')->name('show');
    Route::post('/{token}', 'CustomFormPublicController@publicSubmit')->name('submit');
    Route::get('/{token}/success', 'CustomFormPublicController@publicSuccess')->name('success');
});
