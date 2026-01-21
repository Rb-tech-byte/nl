<?php

// QUICK FIX FOR PESAPAL - Run this file directly
// Usage: php fix-pesapal.php

require __DIR__ . '/vendor/autoload.php';

$app = require_once __DIR__ . '/bootstrap/app.php';
$app->make('Illuminate\Contracts\Console\Kernel')->bootstrap();

echo "=== PESAPAL QUICK FIX ===\n\n";

// Test 1: Check credentials
echo "1. Checking credentials...\n";
$creds = \App\Models\PaymentGatewayCredentials::first();

if (!$creds) {
    echo "   ❌ NO CREDENTIALS FOUND!\n";
    echo "   Please add Pesapal credentials in admin panel first.\n";
    exit(1);
}

echo "   ✓ Consumer Key: " . ($creds->pesapal_consumer_key ? 'EXISTS' : 'MISSING') . "\n";
echo "   ✓ Consumer Secret: " . ($creds->pesapal_consumer_secret ? 'EXISTS' : 'MISSING') . "\n";
echo "   ✓ IPN ID: " . ($creds->pesapal_ipn_id ? 'EXISTS' : 'MISSING') . "\n";
echo "   ✓ Status: " . $creds->pesapal_status . "\n";
echo "   ✓ Mode: " . $creds->pesapal_mode . "\n\n";

// Test 2: Test API connection
echo "2. Testing Pesapal API connection...\n";

$baseUrl = $creds->pesapal_mode === 'live' 
    ? 'https://pay.pesapal.com/v3' 
    : 'https://cybqa.pesapal.com/pesapalv3';

echo "   Base URL: $baseUrl\n";

try {
    $response = \Illuminate\Support\Facades\Http::post($baseUrl . '/api/Auth/RequestToken', [
        'consumer_key' => $creds->pesapal_consumer_key,
        'consumer_secret' => $creds->pesapal_consumer_secret,
    ]);
    
    if ($response->successful()) {
        $token = $response->json()['token'] ?? null;
        if ($token) {
            echo "   ✅ API CONNECTION SUCCESSFUL!\n";
            echo "   Token received: " . substr($token, 0, 20) . "...\n\n";
        } else {
            echo "   ❌ No token in response\n";
            echo "   Response: " . $response->body() . "\n\n";
        }
    } else {
        echo "   ❌ API REQUEST FAILED\n";
        echo "   Status: " . $response->status() . "\n";
        echo "   Response: " . $response->body() . "\n\n";
    }
} catch (\Exception $e) {
    echo "   ❌ ERROR: " . $e->getMessage() . "\n\n";
}

// Test 3: Check route
echo "3. Checking route...\n";
try {
    $url = route('payment.pesapal');
    echo "   ✓ Route exists: $url\n\n";
} catch (\Exception $e) {
    echo "   ❌ Route not found: " . $e->getMessage() . "\n\n";
}

echo "=== FIX COMPLETE ===\n";
echo "\nIf API connection is successful, Pesapal should work.\n";
echo "If not, check:\n";
echo "1. Credentials are correct\n";
echo "2. Mode matches credentials (sandbox/live)\n";
echo "3. Internet connection\n";
