<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::table('payment_gateway_credentials', function (Blueprint $table) {
            $columns = [
                'paypal_client_id', 'paypal_secret', 'paypal_status', 'paypal_mode', 'sandbox_paypal_client_id', 'sandbox_paypal_secret',
                'stripe_client_id', 'stripe_secret', 'stripe_webhook_secret', 'stripe_status', 'live_stripe_client_id', 'live_stripe_secret', 'live_stripe_webhook_secret', 'test_stripe_client_id', 'test_stripe_secret', 'test_stripe_webhook_secret', 'stripe_mode',
                'razorpay_key', 'razorpay_secret', 'razorpay_status', 'live_razorpay_key', 'live_razorpay_secret', 'test_razorpay_key', 'test_razorpay_secret', 'razorpay_mode',
                'paystack_key', 'paystack_secret', 'paystack_status', 'paystack_merchant_email', 'paystack_payment_url', 'paystack_mode', 'test_paystack_key', 'test_paystack_secret', 'test_paystack_merchant_email',
                'mollie_api_key', 'mollie_status',
                'payfast_merchant_id', 'payfast_merchant_key', 'payfast_passphrase', 'payfast_mode', 'payfast_status', 'test_payfast_merchant_id', 'test_payfast_merchant_key', 'test_payfast_passphrase',
                'authorize_api_login_id', 'authorize_transaction_key', 'authorize_environment', 'authorize_status',
                'square_application_id', 'square_access_token', 'square_location_id', 'square_environment', 'square_status',
                'flutterwave_status', 'flutterwave_mode', 'test_flutterwave_key', 'test_flutterwave_secret', 'test_flutterwave_hash', 'live_flutterwave_key', 'live_flutterwave_secret', 'live_flutterwave_hash', 'flutterwave_webhook_secret_hash'
            ];

            foreach ($columns as $column) {
                if (Schema::hasColumn('payment_gateway_credentials', $column)) {
                    $table->dropColumn($column);
                }
            }
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        // Dropping columns is a destructive operation. 
        // We aren't implementing down() to restore them as the data would be lost anyway.
    }
};
