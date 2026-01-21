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
        Schema::table('research_project_files', function (Blueprint $table) {
            $table->string('title')->nullable()->after('filename');
            $table->text('description')->nullable()->after('title');
            $table->string('cover_image')->nullable()->after('description');
            $table->string('category')->nullable()->default('General')->after('cover_image');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('research_project_files', function (Blueprint $table) {
            $table->dropColumn(['title', 'description', 'cover_image', 'category']);
        });
    }
};
