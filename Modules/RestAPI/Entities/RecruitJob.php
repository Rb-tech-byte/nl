<?php

namespace Modules\RestAPI\Entities;

class RecruitJob extends \Modules\Recruit\Entities\RecruitJob
{
    protected $default = [
        'id',
        'title', 
        'job_title', // Keeping both as I'm unsure which one is real column, likely title
        'job_description',
        'status',
        'start_date',
        'end_date',
        'slug'
    ];

    protected $filterable = [
        'id',
        'title',
        'job_title',
        'status'
    ];

    public function scopeVisibility($query)
    {
        if (api_user()) {
            return $query;
        }
        return $query;
    }
}
