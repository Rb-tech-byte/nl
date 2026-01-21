<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use App\Models\Module;
use App\Models\Permission;
use App\Models\Role;
use App\Models\User;
use App\Models\Company;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        $moduleName = 'research';
        
        // 1. Create Module
        $module = Module::firstOrCreate(['module_name' => $moduleName], [
            'description' => 'Research Projects Management',
        ]);

        // 2. Define Permissions
        $permissions = [
            [
                'name' => 'add_research',
                'display_name' => 'Add Research Projects',
                'allowed_permissions' => Permission::ALL_NONE,
            ],
            [
                'name' => 'view_research',
                'display_name' => 'View Research Projects',
                'allowed_permissions' => Permission::ALL_4_ADDED_1_OWNED_2_BOTH_3_NONE_5,
            ],
            [
                'name' => 'edit_research',
                'display_name' => 'Edit Research Projects',
                'allowed_permissions' => Permission::ALL_4_ADDED_1_OWNED_2_BOTH_3_NONE_5,
            ],
            [
                'name' => 'delete_research',
                'display_name' => 'Delete Research Projects',
                'allowed_permissions' => Permission::ALL_4_ADDED_1_OWNED_2_BOTH_3_NONE_5,
            ]
        ];

        foreach ($permissions as $perm) {
            $permission = Permission::firstOrCreate(
                ['name' => $perm['name'], 'module_id' => $module->id],
                [
                    'display_name' => $perm['display_name'],
                    'is_custom' => 1,
                    'allowed_permissions' => $perm['allowed_permissions']
                ]
            );

            // 3. Assign to Roles for each Company
            $companies = Company::all();
            
            foreach($companies as $company) {
                // Admin Role
                $adminRole = Role::where('name', 'admin')->where('company_id', $company->id)->first();
                if ($adminRole) {
                   if (!$adminRole->permissions()->where('permission_id', $permission->id)->exists()) {
                       $allType = \App\Models\PermissionType::where('name', 'all')->first();
                       $adminRole->permissions()->create([
                           'permission_id' => $permission->id, 
                           'permission_type_id' => $allType->id ?? 4
                       ]);
                   }
                }

                if ($perm['name'] == 'view_research') {
                     $employeeRole = Role::where('name', 'employee')->where('company_id', $company->id)->first();
                     if ($employeeRole && !$employeeRole->permissions()->where('permission_id', $permission->id)->exists()) {
                         $allType = \App\Models\PermissionType::where('name', 'all')->first();
                         $employeeRole->permissions()->create([
                             'permission_id' => $permission->id,
                             'permission_type_id' => $allType->id ?? 4
                         ]);
                     }
                     
                     $clientRole = Role::where('name', 'client')->where('company_id', $company->id)->first();
                     if ($clientRole && !$clientRole->permissions()->where('permission_id', $permission->id)->exists()) {
                         $allType = \App\Models\PermissionType::where('name', 'all')->first();
                         $clientRole->permissions()->create([
                             'permission_id' => $permission->id,
                             'permission_type_id' => $allType->id ?? 4
                         ]);
                     }
                }
            }
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        // Remove permissions
        $module = Module::where('module_name', 'research')->first();
        if ($module) {
            Permission::where('module_id', $module->id)->delete();
            $module->delete();
        }
    }
};
