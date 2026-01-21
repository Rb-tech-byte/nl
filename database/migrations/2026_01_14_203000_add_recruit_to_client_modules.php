<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use App\Models\Company;
use App\Models\ModuleSetting;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        $companies = Company::all();
        
        foreach ($companies as $company) {
            // Check if exists
            $exists = ModuleSetting::where('company_id', $company->id)
                ->where('module_name', 'recruit')
                ->where('type', 'client')
                ->exists();
                
            if (!$exists) {
                $setting = new ModuleSetting();
                $setting->company_id = $company->id;
                $setting->module_name = 'recruit';
                $setting->status = 'active';
                $setting->type = 'client';
                $setting->save();
            }
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        ModuleSetting::where('module_name', 'recruit')
            ->where('type', 'client')
            ->delete();
    }
};
