<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up()
    {
        if (!Schema::hasTable('research_projects')) {
            Schema::create('research_projects', function (Blueprint $table) {
                $table->id();
                $table->string('title');
                $table->text('description')->nullable();
                $table->date('start_date')->nullable();
                $table->date('end_date')->nullable();
                $table->enum('status', ['ongoing', 'completed', 'hold'])->default('ongoing');
                $table->integer('user_id')->nullable(); 
                $table->timestamps();
            });
        }
    }

    public function down()
    {
        Schema::dropIfExists('research_projects');
    }
};
