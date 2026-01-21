<?php

namespace Modules\RestAPI\Http\Controllers;

use Modules\RestAPI\Entities\Order;

class OrderController extends ApiBaseController
{
    protected $model = Order::class;
}
