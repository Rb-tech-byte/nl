<?php
// Fix User Permissions
require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

echo "Starting Permission Fix...\n";

// 1. Get Permission IDs
$perms = \App\Models\Permission::whereIn('name', [
    'add_research', 'view_research', 'edit_research', 'delete_research'
])->get();

if ($perms->isEmpty()) {
    die("Permissions not found!");
}

echo "Found " . $perms->count() . " research permissions.\n";

// 2. Get All Type ID (usually 4)
$allType = \App\Models\PermissionType::where('name', 'all')->first();
$allTypeId = $allType ? $allType->id : 4; 
echo "Using 'all' permission type ID: $allTypeId\n";

// 3. Assign to Admins
$admins = \App\Models\User::join('role_user', 'users.id', '=', 'role_user.user_id')
    ->join('roles', 'role_user.role_id', '=', 'roles.id')
    ->where('roles.name', 'admin')
    ->select('users.id', 'users.name')
    ->get();

foreach ($admins as $admin) {
    echo "Processing Admin: {$admin->name} ({$admin->id})\n";
    foreach ($perms as $perm) {
        $exists = \App\Models\UserPermission::where('user_id', $admin->id)
            ->where('permission_id', $perm->id)
            ->first();
            
        if (!$exists) {
            \App\Models\UserPermission::create([
                'user_id' => $admin->id,
                'permission_id' => $perm->id,
                'permission_type_id' => $allTypeId
            ]);
            echo "  + Granted {$perm->name}\n";
        } else {
             // Ensure it is set to ALL
             if ($exists->permission_type_id != $allTypeId) {
                 $exists->permission_type_id = $allTypeId;
                 $exists->save();
                 echo "  ~ Updated {$perm->name} to ALL\n";
             }
        }
    }
}

// 4. Also force clear cache for these users
foreach ($admins as $admin) {
    cache()->forget('sidebar_user_perms_' . $admin->id);
    echo "Cleared cache for user {$admin->id}\n";
}

echo "Done!\n";
