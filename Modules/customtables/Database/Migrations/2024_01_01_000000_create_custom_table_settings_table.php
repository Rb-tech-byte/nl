<?php

use Illuminate\Support\Facades\Schema;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Database\Migrations\Migration;

return new class extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        if (!Schema::hasTable('custom_table_settings')) {
            Schema::create('custom_table_settings', function (Blueprint $table) {
                $table->id();
                $table->integer('user_id')->unsigned()->index();
                $table->string('table_name');
                $table->json('columns')->nullable();
                $table->timestamps();
            });
        }
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('custom_table_settings');
    }
};
