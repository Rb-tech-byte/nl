<?php
require __DIR__.'/vendor/autoload.php';
$_SERVER['REMOTE_ADDR'] = '127.0.0.1';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Http\Kernel::class);
$kernel->handle(Illuminate\Http\Request::capture());

use App\Models\Module;
use App\Models\Permission;
use App\Models\Role;
use App\Models\PermissionType;
use App\Models\PermissionRole;

$recruit = Module::where('module_name', 'recruit')->first();
if (!$recruit) {
    echo "Recruit module not found.\n";
    exit;
}

$permissions = Permission::where('module_id', $recruit->id)->get();
echo "Found " . $permissions->count() . " permissions for Recruit module.\n";

$clientRole = Role::where('name', 'client')->first();
if (!$clientRole) {
    echo "Client role not found.\n";
    exit;
}

$count = 0;
foreach ($permissions as $permission) {
    // Check if permission already exists
    $exists = PermissionRole::where('permission_id', $permission->id)
        ->where('role_id', $clientRole->id)
        ->exists();

    if ($exists) {
        // Update to ALL
        PermissionRole::where('permission_id', $permission->id)
            ->where('role_id', $clientRole->id)
            ->update(['permission_type_id' => PermissionType::ALL]);
    } else {
        // Create new
        PermissionRole::create([
            'permission_id' => $permission->id,
            'role_id' => $clientRole->id,
            'permission_type_id' => PermissionType::ALL
        ]);
    }
    $count++;
}

echo "Updated $count permissions for Client role to ALL.\n";
