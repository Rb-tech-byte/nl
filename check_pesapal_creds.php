<?php
require __DIR__.'/vendor/autoload.php';
$_SERVER['REMOTE_ADDR'] = '127.0.0.1';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Http\Kernel::class);
$kernel->handle(Illuminate\Http\Request::capture());

try {
    $cred = App\Models\PaymentGatewayCredentials::first();
    echo "Pesapal Settings:\n";
    echo "Mode: " . $cred->pesapal_mode . "\n";
    echo "Consumer Key: " . ($cred->pesapal_consumer_key ? 'SET' : 'MISSING') . "\n";
    echo "Consumer Secret: " . ($cred->pesapal_consumer_secret ? 'SET' : 'MISSING') . "\n";
    echo "IPN ID: '" . $cred->pesapal_ipn_id . "'\n"; // Quote to see whitespace
} catch (\Exception $e) {
    echo "Error: " . $e->getMessage() . "\n";
}
