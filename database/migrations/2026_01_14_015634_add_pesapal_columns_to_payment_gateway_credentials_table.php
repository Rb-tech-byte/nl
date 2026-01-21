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
            $table->string('pesapal_consumer_key')->nullable();
            $table->string('pesapal_consumer_secret')->nullable();
            $table->string('pesapal_ipn_id')->nullable();
            $table->enum('pesapal_status', ['active', 'deactive'])->default('deactive');
            $table->enum('pesapal_mode', ['live', 'sandbox'])->default('sandbox');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('payment_gateway_credentials', function (Blueprint $table) {
            //
        });
    }
};
