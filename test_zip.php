<?php
// Force load the Macellan\Zip classes
require_once __DIR__ . '/vendor/macellan/laravel-zip/src/ZipServiceProvider.php';
require_once __DIR__ . '/vendor/macellan/laravel-zip/src/ZipFacade.php';
require_once __DIR__ . '/vendor/macellan/laravel-zip/src/Zip.php';
require_once __DIR__ . '/vendor/macellan/laravel-zip/src/ZipManager.php';

echo "Files loaded successfully!\n";

// Now test autoload
require __DIR__.'/vendor/autoload.php';

if (class_exists('Macellan\Zip\ZipServiceProvider')) {
    echo "✓ ZipServiceProvider class exists\n";
} else {
    echo "✗ ZipServiceProvider class NOT found\n";
}

if (class_exists('Macellan\Zip\Zip')) {
    echo "✓ Zip class exists\n";
} else {
    echo "✗ Zip class NOT found\n";
}
