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
        Schema::create('research_project_payments', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('research_project_id');
            $table->decimal('amount', 10, 2);
            $table->string('payment_method')->default('pesapal');
            $table->string('transaction_id')->nullable();
            $table->string('pesapal_tracking_id')->nullable();
            $table->string('pesapal_merchant_reference')->nullable();
            $table->string('status')->default('pending');
            $table->json('payment_data')->nullable();
            $table->timestamp('verified_at')->nullable();
            $table->unsignedInteger('verified_by')->nullable();
            $table->timestamps();

            $table->foreign('research_project_id')->references('id')->on('research_projects')->onDelete('cascade');
            $table->foreign('verified_by')->references('id')->on('users')->onDelete('set null');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('research_project_payments');
    }
};
