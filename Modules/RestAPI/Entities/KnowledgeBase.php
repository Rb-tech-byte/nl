<?php

namespace Modules\RestAPI\Entities;

class KnowledgeBase extends \App\Models\KnowledgeBase
{
    protected $default = [
        'id',
        'heading',
        'description',
        'category_id',
        'to',
        'created_at'
    ];

    protected $filterable = [
        'id',
        'heading',
        'category_id',
        'to'
    ];

    public function scopeVisibility($query)
    {
        return $query;
    }
}
