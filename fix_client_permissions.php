<?php
// Fix Client Permissions for Research Module
require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

echo "Starting Client Permission Fix...\n";

// 1. Get Permission IDs
$permissions = \App\Models\Permission::whereIn('name', [
    'add_research', 'view_research', 'edit_research', 'delete_research'
])->get();

if ($permissions->isEmpty()) {
    die("Permissions not found!");
}

// 2. Get Permission Types
$allType = \App\Models\PermissionType::where('name', 'all')->first();
$allTypeId = $allType ? $allType->id : 4; 

// 3. Get Client Roles (across all companies)
$clientRoles = \App\Models\Role::where('name', 'client')->get();

foreach ($clientRoles as $role) {
    echo "Processing Role: {$role->name} (Company: {$role->company_id})\n";
    
    // Helper function for safe update/insert
    $safeUpdate = function($modelClass, $where, $data) {
        $exists = $modelClass::where($where)->exists();
        if ($exists) {
            $modelClass::where($where)->update($data);
        } else {
            $modelClass::insert(array_merge($where, $data));
        }
    };

    // A. View Permission (All)
    $viewPermId = $permissions->where('name', 'view_research')->first()->id;
    $safeUpdate(\App\Models\PermissionRole::class, ['role_id' => $role->id, 'permission_id' => $viewPermId], ['permission_type_id' => 4]);
    echo "  + Role Perm Set: view_research -> All\n";

    // B. Add/Edit/Delete (None)
    $restricted = ['add_research', 'edit_research', 'delete_research'];
    foreach ($restricted as $rPerm) {
        $rPermId = $permissions->where('name', $rPerm)->first()->id;
        $safeUpdate(\App\Models\PermissionRole::class, ['role_id' => $role->id, 'permission_id' => $rPermId], ['permission_type_id' => 5]);
        echo "  - Role Perm Set: $rPerm -> None\n";
    }

    // C. Sync to Users of this Role
    $users = $role->users;
    foreach ($users as $user) {
        echo "    Syncing User: {$user->name} ({$user->id})\n";
        
        // Sync View
        $safeUpdate(\App\Models\UserPermission::class, ['user_id' => $user->id, 'permission_id' => $viewPermId], ['permission_type_id' => 4]);

        // Sync Restricted
        foreach ($restricted as $rPerm) {
             $rPermId = $permissions->where('name', $rPerm)->first()->id;
             $safeUpdate(\App\Models\UserPermission::class, ['user_id' => $user->id, 'permission_id' => $rPermId], ['permission_type_id' => 5]);
        }

        // Clear User Cache
        cache()->forget('sidebar_user_perms_' . $user->id);
        cache()->forget('user_modules_' . $user->id);
    }
}

echo "Done! Caches cleared.\n";
