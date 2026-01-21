<?php

namespace Modules\CustomForms\Models;

use App\Models\BaseModel;
use App\Traits\HasCompany;

class CustomFormSubmission extends BaseModel
{
    use HasCompany;

    protected $table = 'custom_form_submissions';

    protected $fillable = [
        'company_id',
        'custom_form_id',
        'data'
    ];

    protected $casts = [
        'data' => 'array'
    ];
}
