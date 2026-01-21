<?php
// Standalone debugger
require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

// Login as first admin user to simulate
$user = \App\Models\User::first();
auth()->login($user);

echo "\n--- DEBUGGING USER {$user->id} ({$user->email}) ---\n";

// 1. Module Check
// We need to simulate user_modules() but it might depend on session/auth
// Let's just check the DB directly for what user_modules() queries
$role = $user->roles->first();
echo "Role: " . ($role ? $role->name : 'None') . "\n";
echo "Type: " . ($role && $role->name == 'client' ? 'client' : ($role && $role->name == 'employee' ? 'employee' : 'admin')) . "\n";

$type = 'admin'; // forcing check for admin
$setting = \App\Models\ModuleSetting::where('company_id', $user->company_id)
    ->where('type', $type)
    ->where('module_name', 'research')
    ->first();

echo "Module 'research' DB Status: " . ($setting ? $setting->status : 'NOT FOUND') . "\n";

// 2. Permission Check using the helper logic directly
$permissionName = 'view_research';
$perm = \App\Models\Permission::where('name', $permissionName)->first();

if (!$perm) {
    echo "CRITICAL: Permission '$permissionName' does NOT exist in permissions table!\n";
} else {
    echo "Permission '$permissionName' ID: {$perm->id}\n";
    
    // Check if user has this permission assigned
    $userPerm = \App\Models\UserPermission::where('user_id', $user->id)
        ->where('permission_id', $perm->id)
        ->first();
        
    if ($userPerm) {
        echo "User has permission assigned. Type ID: {$userPerm->permission_type_id}\n";
        $pType = \App\Models\PermissionType::find($userPerm->permission_type_id);
        echo "Type Name: " . ($pType ? $pType->name : 'Unknown') . "\n"; // 4=all, 5=none
    } else {
        echo "User does NOT have this permission assigned in user_permissions table.\n";
    }
}

// Check sidebar_user_perms cache
$cacheKey = 'sidebar_user_perms_' . $user->id;
if (cache()->has($cacheKey)) {
    echo "\nCache '$cacheKey' exists.\n";
    $cached = cache($cacheKey);
    if (isset($cached['view_research'])) {
        echo "Cached 'view_research' value: {$cached['view_research']}\n";
    } else {
        echo "Cached 'view_research' key is MISSING.\n";
    }
} else {
    echo "\nCache '$cacheKey' does NOT exist.\n";
}
