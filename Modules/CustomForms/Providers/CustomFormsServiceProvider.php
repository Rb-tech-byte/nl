<?php

namespace Modules\CustomForms\Providers;

use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Facades\Route;
use Illuminate\Support\Facades\Config;

class CustomFormsServiceProvider extends ServiceProvider
{
    /**
     * Boot the application events.
     *
     * @return void
     */
    public function boot()
    {
        $this->registerTranslations();
        $this->registerRoutes();
        $this->registerViews();
        $this->loadMigrationsFrom(__DIR__ . '/../Database/Migrations');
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
     * Register translations.
     *
     * @return void
     */
    protected function registerTranslations()
    {
        $langPath = resource_path('lang/modules/customforms');

        if (is_dir($langPath)) {
            $this->loadTranslationsFrom($langPath, 'customforms');
        } else {
            $this->loadTranslationsFrom(__DIR__ . '/../Resources/lang', 'customforms');
        }
    }

    /**
     * Register routes.
     *
     * @return void
     */
    protected function registerRoutes()
    {
        Route::group([
            'middleware' => ['web'], // Removed 'auth' to allow public forms, will handle auth in controller/routes
            'namespace' => 'Modules\CustomForms\Http\Controllers',
            'prefix' => 'customforms',
            'as' => 'customforms.',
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
        $viewPath = resource_path('views/modules/customforms');
        $sourcePath = __DIR__ . '/../Resources/views';

        $this->publishes([
            $sourcePath => $viewPath
        ], 'views');

        $this->loadViewsFrom(array_merge(array_map(function ($path) {
            return $path . '/modules/customforms';
        }, Config::get('view.paths')), [$sourcePath]), 'customforms');
    }
}
