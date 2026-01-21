<?php

namespace Modules\Customtables\Models;

use Illuminate\Database\Eloquent\Model;

class CustomTableSetting extends Model
{
    protected $fillable = ['user_id', 'table_name', 'columns'];
}
