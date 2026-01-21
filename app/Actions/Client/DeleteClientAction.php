<?php

namespace App\Actions\Client;

use App\Models\User;
use App\Models\UniversalSearch;
use App\Models\Notification;
use App\Models\Lead;
use Illuminate\Support\Facades\DB;

class DeleteClientAction
{
    public function execute(User $user): void
    {
        DB::transaction(function () use ($user) {
            
            // Delete Universal Search
            UniversalSearch::where('searchable_id', $user->id)
                ->where('module_type', 'client')
                ->delete();

            // Delete Notifications
            // Using raw LIKE queries on JSON data is old school and fragile, but maintaining logic for now.
            Notification::whereNull('read_at')
                ->where(function ($q) use ($user) {
                    $q->where('data', 'like', '{"id":' . $user->id . ',%');
                    $q->orWhere('data', 'like', '%,"name":' . $user->name . ',%'); 
                    $q->orWhere('data', 'like', '%,"user_one":' . $user->id . ',%');
                    $q->orWhere('data', 'like', '%,"client_id":' . $user->id . '%');
                })->delete();

            // Unlink Leads
            Lead::where('client_id', $user->id)->update(['client_id' => null]);

            // Delete User
            $user->delete();
        });
    }
}
