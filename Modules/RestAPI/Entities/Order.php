<?php

namespace Modules\RestAPI\Entities;

class Order extends \App\Models\Order
{
    protected $default = [
        'id',
        'order_number',
        'total',
        'order_date',
        'status',
        'client_id'
    ];

    protected $filterable = [
        'id',
        'status',
        'client_id',
        'order_date'
    ];

    public function scopeVisibility($query)
    {
        if (api_user()) {
            if (api_user()->hasRole('client')) {
                return $query->where('client_id', api_user()->id);
            }
            return $query;
        }
        return $query;
    }
}
