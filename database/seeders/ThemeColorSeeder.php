<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\ThemeSetting;
use App\Models\Company;

class ThemeColorSeeder extends Seeder
{
    public function run()
    {
        $company = Company::first();
        if (!$company) return;

        // Brand Colors
        $brandRed = '#C72027';
        $brandBlue = '#1B3F95';
        $brandPurple = '#7D3F98';

        $settings = ThemeSetting::where('company_id', $company->id)->get();

        foreach($settings as $setting) {
             $setting->header_color = $brandRed; 
             $setting->link_color = $brandBlue;
             
             // Optional: Set Sidebar to Blue for strong branding
             // $setting->sidebar_color = $brandBlue;
             // $setting->sidebar_text_color = '#ffffff';
             
             $setting->save();
        }
    }
}
