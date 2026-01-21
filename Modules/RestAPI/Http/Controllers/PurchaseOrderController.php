<?php

namespace Modules\RestAPI\Http\Controllers;

use Modules\RestAPI\Entities\PurchaseOrder;

class PurchaseOrderController extends ApiBaseController
{
    protected $model = PurchaseOrder::class;
}
