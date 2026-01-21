<?php

namespace Modules\RestAPI\Entities;

class PurchaseOrder extends \Modules\Purchase\Entities\PurchaseOrder
{
    protected $default = [
        'id',
        'purchase_order_number',
        'purchase_date',
        'expected_delivery_date',
        'vendor_id',
        'total',
        'client_details' // This accessor/relation might need verification, skipping complex ones
    ];

    protected $filterable = [
        'id',
        'purchase_order_number',
        'vendor_id',
        'purchase_date'
    ];

    public function scopeVisibility($query)
    {
        return $query;
    }
}
