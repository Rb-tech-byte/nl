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
        // 1. Update research_projects
        Schema::table('research_projects', function (Blueprint $table) {
            // Add Client Relationship
            if (!Schema::hasColumn('research_projects', 'client_id')) {
                $table->integer('client_id')->unsigned()->nullable()->after('user_id');
                // $table->foreign('client_id')->references('id')->on('users')->onDelete('cascade');
            }
            
            // Add Financials & Status
            if (!Schema::hasColumn('research_projects', 'price')) {
                $table->decimal('price', 10, 2)->default(0)->after('status');
            }
            if (!Schema::hasColumn('research_projects', 'currency_id')) {
                $table->integer('currency_id')->unsigned()->nullable()->after('price');
            }
            if (!Schema::hasColumn('research_projects', 'payment_status')) {
                $table->enum('payment_status', ['unpaid', 'paid'])->default('unpaid')->after('price');
            }
            
            // Add Content for Rich Text Preview
            if (!Schema::hasColumn('research_projects', 'project_content')) {
                $table->longText('project_content')->nullable()->after('description');
            }

             // Additional metadata
             if (!Schema::hasColumn('research_projects', 'company_id')) {
                $table->integer('company_id')->unsigned()->nullable()->after('id');
            }
        });

        // 2. Create Comments Table (Approvals/Reviews)
        if (!Schema::hasTable('research_project_comments')) {
            Schema::create('research_project_comments', function (Blueprint $table) {
                $table->id();
                $table->unsignedBigInteger('research_project_id');
                $table->integer('user_id')->unsigned(); // Commenter
                $table->text('comment');
                $table->enum('type', ['general', 'approval'])->default('general');
                $table->timestamps();
                
                $table->foreign('research_project_id')->references('id')->on('research_projects')->onDelete('cascade');
            });
        }

        // 3. Create Files Table (Deliverables)
        if (!Schema::hasTable('research_project_files')) {
            Schema::create('research_project_files', function (Blueprint $table) {
                $table->id();
                $table->unsignedBigInteger('research_project_id');
                $table->integer('user_id')->unsigned(); // Uploader
                
                $table->string('filename');
                $table->string('hashname');
                $table->string('size')->nullable();
                $table->string('external_link')->nullable();
                
                // Security/Access
                $table->boolean('download_requires_payment')->default(true);
                
                $table->timestamps();
                
                $table->foreign('research_project_id')->references('id')->on('research_projects')->onDelete('cascade');
            });
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('research_project_files');
        Schema::dropIfExists('research_project_comments');
        
        Schema::table('research_projects', function (Blueprint $table) {
            $table->dropColumn(['client_id', 'price', 'currency_id', 'payment_status', 'project_content', 'company_id']);
        });
    }
};
