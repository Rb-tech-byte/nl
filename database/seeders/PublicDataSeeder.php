<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Product;
use App\Models\ProductCategory;
use App\Models\Company;
use App\Models\UnitType;
use App\Models\Tax;

class PublicDataSeeder extends Seeder
{
    public function run()
    {
        $company = Company::first();
        if(!$company) return;

        // Ensure default unit exists
        $unit = UnitType::firstOrCreate(['unit_type' => 'Session'], ['company_id' => $company->id, 'default' => 1]);

        // Create Categories
        $consultation = ProductCategory::firstOrCreate(
            ['category_name' => 'Consultation'], 
            ['company_id' => $company->id]
        );
        
        $services = ProductCategory::firstOrCreate(
            ['category_name' => 'Services'], 
            ['company_id' => $company->id]
        );

        // Consultation Products (from Image 1)
        $consultations = [
            [
                'name' => 'Research Title', 
                'price' => 10000, 
                'description' => 'Perfect for getting started with your research project.'
            ],
            [
                'name' => 'Objectives', 
                'price' => 30000, 
                'description' => 'Comprehensive consultation for research objectives.'
            ],
            [
                'name' => 'Full Package', 
                'price' => 55000, 
                'description' => 'Complete research consultation package.'
            ]
        ];

        foreach($consultations as $item) {
            Product::firstOrCreate(
                ['name' => $item['name'], 'category_id' => $consultation->id],
                [
                    'price' => $item['price'],
                    'description' => $item['description'],
                    'allow_purchase' => 1,
                    'company_id' => $company->id,
                    'unit_id' => $unit->id,
                    'taxes' => null // No tax for demo
                ]
            );
        }

        // Services Products (from Image 2)
        $serviceItems = [
            [
                'name' => 'Research Title Development', 
                'price' => 150000, 
                'description' => 'A compelling research title is the foundation of any successful academic project. Our expert team crafts titles that are Clear and concise.'
            ],
            [
                'name' => 'Research Objectives Formulation', 
                'price' => 250000, 
                'description' => 'Well-defined research objectives provide clear direction for your study. Our experts create objectives that are Specific and measurable.'
            ],
            [
                'name' => 'Problem Statement Development', 
                'price' => 120000, 
                'description' => 'A strong problem statement establishes the significance of your research. We develop statements that clearly define the research problem.'
            ]
        ];

         foreach($serviceItems as $item) {
            Product::firstOrCreate(
                ['name' => $item['name'], 'category_id' => $services->id],
                [
                    'price' => $item['price'],
                    'description' => $item['description'],
                    'allow_purchase' => 1,
                    'company_id' => $company->id,
                    'unit_id' => $unit->id,
                    'taxes' => null
                ]
            );
        }
    }
}
