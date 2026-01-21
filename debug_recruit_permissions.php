<?php
require __DIR__.'/vendor/autoload.php';
$_SERVER['REMOTE_ADDR'] = '127.0.0.1';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Http\Kernel::class);
$kernel->handle(Illuminate\Http\Request::capture());

// List Recruit Permissions
$recruit = \App\Models\Module::where('module_name', 'recruit')->first();
if (!$recruit) {
    echo "Recruit module not found.\n";
    // It might be 'Recruit' case sensitive or not in modules table but in config
    // Actually modules table usually has all modules installed
} 

$permissions = \App\Models\Permission::where('module_id', $recruit->id ?? 0)->orWhere('name', 'like', '%recruit%')->get();
echo "Permissions found: " . $permissions->count() . "\n";
foreach($permissions as $p) {
    echo $p->name . " (ID: " . $p->id . ", Module: " . $p->module_id . ")\n";
}

$clientRole = \App\Models\Role::where('name', 'client')->first();
echo "\nClient Role ID: " . $clientRole->id . "\n";

// Current Client Permissions for Recruit
if ($clientRole) {
    $rolePerms = $clientRole->permissions()->whereIn('permission_id', $permissions->pluck('id'))->get();
    echo "Current Client Recruit Perms:\n";
    foreach($rolePerms as $rp) {
        echo $rp->name . " (Type: " . $rp->pivot->permission_type_id . ")\n";
    }
}
