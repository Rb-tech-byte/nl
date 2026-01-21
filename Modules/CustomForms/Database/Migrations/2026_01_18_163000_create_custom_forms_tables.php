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
        Schema::create('custom_forms', function (Blueprint $table) {
            $table->id();
            $table->unsignedInteger('company_id');
            $table->foreign('company_id')->references('id')->on('companies')->onDelete('cascade');
            
            $table->string('title');
            $table->text('description')->nullable();
            $table->string('public_token')->unique()->nullable();
            $table->enum('status', ['active', 'inactive'])->default('active');
            $table->string('target_module')->nullable(); // e.g., lead, ticket
            
            $table->unsignedInteger('created_by')->nullable();
            $table->foreign('created_by')->references('id')->on('users')->onDelete('set null');
            
            $table->json('settings')->nullable(); // UI settings, etc.
            $table->timestamps();
        });

        Schema::create('custom_form_fields', function (Blueprint $table) {
            $table->id();
            $table->foreignId('custom_form_id')->constrained('custom_forms')->onDelete('cascade');
            $table->string('type'); // text, select, file, etc.
            $table->string('label');
            $table->string('name'); // internal identifier
            $table->string('placeholder')->nullable();
            $table->boolean('required')->default(false);
            $table->json('options')->nullable(); // For select/radio
            $table->string('mapping')->nullable(); // e.g., lead.name
            $table->integer('order')->default(0);
            $table->timestamps();
        });

        Schema::create('custom_form_submissions', function (Blueprint $table) {
            $table->id();
            $table->unsignedInteger('company_id');
            $table->foreign('company_id')->references('id')->on('companies')->onDelete('cascade');
            
            $table->foreignId('custom_form_id')->constrained('custom_forms')->onDelete('cascade');
            $table->json('data'); // Form data
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('custom_form_submissions');
        Schema::dropIfExists('custom_form_fields');
        Schema::dropIfExists('custom_forms');
    }
};
