<?php
require __DIR__.'/vendor/autoload.php';

$providers = [
    'Froiden\\RestAPI\\Providers\\ApiServiceProvider',
    'Barryvdh\\TranslationManager\\ManagerServiceProvider',
    'Macellan\\Zip\\ZipServiceProvider',
    'Froiden\\LaravelInstaller\\Providers\\LaravelInstallerServiceProvider',
];

echo "Checking service providers...\n\n";

foreach ($providers as $provider) {
    if (class_exists($provider)) {
        echo "✓ $provider - EXISTS\n";
    } else {
        echo "✗ $provider - MISSING\n";
    }
}
