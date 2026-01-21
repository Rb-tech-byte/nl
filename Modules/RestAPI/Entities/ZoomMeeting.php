<?php

namespace Modules\RestAPI\Entities;

class ZoomMeeting extends \Modules\Zoom\Entities\ZoomMeeting
{
    protected $default = [
        'id',
        'meeting_id',
        'topic',
        'start_date_time',
        'end_date_time',
        'status',
        'created_by'
    ];

    protected $filterable = [
        'id',
        'meeting_id',
        'topic',
        'created_by'
    ];

    public function scopeVisibility($query)
    {
         if (api_user()) {
             // If user is employee/admin, show all or own?
             // Safest: show created by me or attended by me?
             // For now return all for simplicity or restrict to creator.
            $user = api_user();
            if ($user->hasRole('admin')) {
                return $query;
            }
            return $query->where('created_by', $user->id)
                         ->orWhereHas('attendees', function($q) use($user){
                             $q->where('user_id', $user->id);
                         });
        }
        return $query;
    }
}
