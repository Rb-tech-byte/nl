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
        Schema::create('landing_page_settings', function (Blueprint $table) {
            $table->id();
            $table->string('hero_heading')->nullable();
            $table->text('hero_text')->nullable();
            $table->string('hero_button_text')->nullable();
            $table->string('hero_button_link')->nullable();
            $table->string('hero_button_2_text')->nullable();
            $table->string('hero_button_2_link')->nullable();
            $table->string('hero_background_image')->nullable();
            $table->json('features')->nullable();
            $table->json('services')->nullable();
            $table->json('about')->nullable();
            $table->json('objectives')->nullable();
            $table->json('stats')->nullable();
            $table->json('cta')->nullable();
            $table->json('navbar_menu')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('landing_page_settings');
    }
};
