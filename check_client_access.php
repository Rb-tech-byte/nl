<?php
// Check Client Settings
require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

echo "--- Checking Client Research Access ---\n";

// 1. Check Module Setting for Clients
$clientModule = \App\Models\ModuleSetting::where('type', 'client')
    ->where('module_name', 'research')
    ->first();

echo "1. Client Module Setting: ";
if ($clientModule) {
    echo "Found (Status: {$clientModule->status})\n";
} else {
    echo "NOT FOUND\n";
}

// 2. Check Client Role Permissions
$clientRole = \App\Models\Role::where('name', 'client')->first();
if ($clientRole) {
    $perm = \App\Models\Permission::where('name', 'view_research')->first();
    if ($perm) {
        $rolePerm = \App\Models\PermissionRole::where('role_id', $clientRole->id)
            ->where('permission_id', $perm->id)
            ->first();
        
        echo "2. Client Role Permission (view_research): ";
        echo $rolePerm ? "GRANTED (Type ID: {$rolePerm->permission_type_id})" : "NOT GRANTED";
        echo "\n";
    }
}

// 3. User Specific Verification (if any client exists)
$clientUser = \App\Models\User::join('role_user', 'users.id', '=', 'role_user.user_id')
    ->join('roles', 'role_user.role_id', '=', 'roles.id')
    ->where('roles.name', 'client')
    ->first();

if ($clientUser) {
    echo "\nTest Client User: {$clientUser->name} ({$clientUser->email})\n";
    
    // Simulate user_modules()
    $modules = $clientUser->modules; // Accessor
    echo "   User Modules: " . (in_array('research', $modules) ? "INCLUDES 'research'" : "MISSING 'research'") . "\n";
    
    // Check cached sidebar perms
    $cacheKey = 'sidebar_user_perms_' . $clientUser->id;
    $cached = cache($cacheKey);
    echo "   Sidebar Cache 'view_research': " . ($cached['view_research'] ?? 'Not Set') . "\n";
} else {
    echo "\nNo Client user found to test.\n";
}
