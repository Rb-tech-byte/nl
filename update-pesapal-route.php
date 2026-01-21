<?php

// AUTO-FIX PESAPAL ROUTE
// This script updates the route to use the new controller

$routeFile = __DIR__ . '/routes/web-public.php';

if (!file_exists($routeFile)) {
    die("Error: routes/web-public.php not found!\n");
}

$content = file_get_contents($routeFile);

// Find and replace the route
$oldRoute = "Route::post('/payment/pesapal', [\\App\\Http\\Controllers\\Front\\PaymentController::class, 'processPesapal'])->name('payment.pesapal');";
$newRoute = "Route::post('/payment/pesapal', [\\App\\Http\\Controllers\\Front\\PesapalPaymentController::class, 'process'])->name('payment.pesapal');";

if (strpos($content, $newRoute) !== false) {
    echo "✅ Route already updated!\n";
    exit(0);
}

if (strpos($content, $oldRoute) === false) {
    echo "⚠️  Old route not found. Searching for alternative...\n";
    
    // Try alternative formats
    $patterns = [
        "Route::post('/payment/pesapal', [\\App\\Http\\Controllers\\Front\\PaymentController::class, 'processPesapal'])",
        'Route::post(\'/payment/pesapal\', [\App\Http\Controllers\Front\PaymentController::class, \'processPesapal\'])',
    ];
    
    $found = false;
    foreach ($patterns as $pattern) {
        if (strpos($content, $pattern) !== false) {
            echo "Found alternative format, updating...\n";
            $content = str_replace(
                'PaymentController::class, \'processPesapal\'',
                'PesapalPaymentController::class, \'process\'',
                $content
            );
            $found = true;
            break;
        }
    }
    
    if (!$found) {
        echo "❌ Could not find the route to update.\n";
        echo "Please manually update routes/web-public.php\n";
        echo "Change: PaymentController::class, 'processPesapal'\n";
        echo "To: PesapalPaymentController::class, 'process'\n";
        exit(1);
    }
} else {
    $content = str_replace($oldRoute, $newRoute, $content);
}

// Backup original file
copy($routeFile, $routeFile . '.backup');
echo "📦 Backup created: routes/web-public.php.backup\n";

// Write updated content
file_put_contents($routeFile, $content);
echo "✅ Route updated successfully!\n";

// Clear route cache
echo "\n🔄 Clearing route cache...\n";
exec('php artisan route:clear', $output, $return);
if ($return === 0) {
    echo "✅ Route cache cleared\n";
} else {
    echo "⚠️  Could not clear route cache. Run: php artisan route:clear\n";
}

echo "\n✅ DONE! Now test the payment at: http://localhost/nl/public/checkout/4\n";
