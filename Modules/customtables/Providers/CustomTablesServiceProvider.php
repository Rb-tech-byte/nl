<?php

namespace Modules\Customtables\Providers;

use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Facades\Route;

class CustomTablesServiceProvider extends ServiceProvider
{
    /**
     * Boot the application events.
     *
     * @return void
     */
    public function boot()
    {
        $this->registerRoutes();
        $this->registerViews();
        $this->loadMigrationsFrom(__DIR__ . '/../Database/Migrations');
        
        $this->commands([
            \Modules\Customtables\Console\ActivateModuleCommand::class,
            \Modules\Customtables\Console\ModuleClearCompiledShimCommand::class
        ]);
    }

    /**
     * Register the service provider.
     *
     * @return void
     */
    public function register()
    {
        //
    }

    /**
     * Register routes.
     *
     * @return void
     */
    protected function registerRoutes()
    {
        Route::group([
            'middleware' => ['web', 'auth'],
            'namespace' => 'Modules\Customtables\Http\Controllers',
            'prefix' => 'customtables',
            'as' => 'customtables.',
        ], function ($router) {
            require __DIR__ . '/../Routes/web.php';
        });
    }

    /**
     * Register views.
     *
     * @return void
     */
    public function registerViews()
    {
        $viewPath = resource_path('views/modules/customtables');
        $sourcePath = __DIR__ . '/../Resources/views';

        $this->publishes([
            $sourcePath => $viewPath
        ], 'views');

        $this->loadViewsFrom(array_merge(array_map(function ($path) {
            return $path . '/modules/customtables';
        }, \Config::get('view.paths')), [$sourcePath]), 'customtables');
    }
}
