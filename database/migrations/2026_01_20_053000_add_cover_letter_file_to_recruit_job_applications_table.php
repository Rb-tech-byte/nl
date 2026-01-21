<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class AddCoverLetterFileToRecruitJobApplicationsTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::table('recruit_job_applications', function (Blueprint $table) {
            if (!Schema::hasColumn('recruit_job_applications', 'cover_letter_file')) {
                $table->string('cover_letter_file')->nullable()->after('cover_letter');
            }
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('recruit_job_applications', function (Blueprint $table) {
            $table->dropColumn('cover_letter_file');
        });
    }
}
