<?php
require __DIR__.'/vendor/autoload.php';
$_SERVER['REMOTE_ADDR'] = '127.0.0.1';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Http\Kernel::class);
$kernel->handle(Illuminate\Http\Request::capture());

$hash = '09e48c67ac76a5470fd88c9f27974a79a';
echo "Checking hash: $hash\n";

$invoice = \App\Models\Invoice::where('hash', $hash)->first();

if ($invoice) {
    echo "Found Invoice ID: " . $invoice->id . "\n";
    echo "Hash in DB: " . $invoice->hash . "\n";
} else {
    echo "Invoice NOT FOUND with this hash.\n";
    
    // Check if any invoice exists
    $count = \App\Models\Invoice::count();
    $first = \App\Models\Invoice::first();
    echo "Total invoices in DB: $count\n";
    if ($first) {
        echo "First invoice hash: " . $first->hash . "\n";
    }
}
