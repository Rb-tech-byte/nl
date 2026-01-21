<?php
// Minimal test - just try to boot Laravel
define('LARAVEL_START', microtime(true));

require __DIR__.'/vendor/autoload.php';

$app = require_once __DIR__.'/bootstrap/app.php';

echo "Autoload completed\n";
echo "App created\n";

// Check if Macellan\Zip classes exist
$classes = [
    'Macellan\Zip\ZipServiceProvider',
    'Macellan\Zip\Zip',
    'Macellan\Zip\ZipFacade',
];

foreach ($classes as $class) {
    if (class_exists($class)) {
        echo "✓ $class exists\n";
    } else {
        echo "✗ $class NOT found\n";
    }
}
