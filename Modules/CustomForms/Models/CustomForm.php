<?php

namespace Modules\CustomForms\Models;

use App\Models\BaseModel;
use App\Traits\HasCompany;
use Illuminate\Database\Eloquent\Relations\HasMany;

class CustomForm extends BaseModel
{
    use HasCompany;

    protected $table = 'custom_forms';

    protected $fillable = [
        'company_id',
        'title',
        'description',
        'public_token',
        'status',
        'target_module',
        'created_by',
        'settings'
    ];

    protected $casts = [
        'settings' => 'array',
    ];

    public function fields(): HasMany
    {
        return $this->hasMany(CustomFormField::class)->orderBy('order');
    }

    public function submissions(): HasMany
    {
        return $this->hasMany(CustomFormSubmission::class)->latest();
    }
}
