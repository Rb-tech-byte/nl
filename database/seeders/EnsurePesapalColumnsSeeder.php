<?php

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use App\Models\PaymentGatewayCredentials;
use Illuminate\Support\Facades\Crypt;

class EnsurePesapalColumnsSeeder extends Seeder
{
    public function run()
    {
        // Check if row exists
        $creds = PaymentGatewayCredentials::first();
        
        if (!$creds) {
            $creds = new PaymentGatewayCredentials();
        }
        
        // Ensure Pesapal columns have at least default/dummy values if empty
        // logic: if they are null, set them to something to prevent crashes, 
        // effectively resetting them for the user to configure.
        
        if (empty($creds->pesapal_mode)) {
            $creds->pesapal_mode = 'sandbox'; // Safer default
        }
        
        if (empty($creds->pesapal_status)) {
            $creds->pesapal_status = 'deactive'; 
        }
        
        // We verify columns exist by just setting them.
        // If the migration failed, this will crash, alerting us.
        
        $creds->save();
        
        echo "PaymentGatewayCredentials verified/initialized.\n";
        
        // Verify columns
        $columns = \Illuminate\Support\Facades\Schema::getColumnListing('payment_gateway_credentials');
        if (in_array('pesapal_consumer_key', $columns)) {
            echo "Column 'pesapal_consumer_key' exists.\n";
        } else {
             echo "ERROR: Column 'pesapal_consumer_key' MISSING.\n";
        }
    }
}
