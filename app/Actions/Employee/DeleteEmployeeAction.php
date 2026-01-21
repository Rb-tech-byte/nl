<?php

namespace App\Actions\Employee;

use App\Models\User;
use App\Models\UniversalSearch;
use App\Models\Notification;
use App\Models\Session;
use Illuminate\Support\Facades\DB;

class DeleteEmployeeAction
{
    public function execute(User $user): void
    {
        DB::transaction(function () use ($user) {
            $universalSearches = UniversalSearch::where('searchable_id', $user->id)->where('module_type', 'employee')->get();

            if ($universalSearches) {
                foreach ($universalSearches as $universalSearch) {
                    UniversalSearch::destroy($universalSearch->id);
                }
            }

            Notification::whereNull('read_at')
                ->where(function ($q) use ($user) {
                    $q->where('data', 'like', '{"id":' . $user->id . ',%');
                    $q->orWhere('data', 'like', '%,"name":' . $user->name . ',%');
                    $q->orWhere('data', 'like', '%,"user_one":' . $user->id . ',%');
                    $q->orWhere('data', 'like', '%,"user_id":' . $user->id . ',%');
                })->delete();

            Session::where('user_id', $user->id)->delete();
            
            $user->delete();
        });
    }
}
