<?php

namespace Modules\CustomForms\Models;

use App\Models\BaseModel;

class CustomFormField extends BaseModel
{
    protected $table = 'custom_form_fields';

    protected $fillable = [
        'custom_form_id',
        'type',
        'label',
        'name',
        'placeholder',
        'required',
        'options',
        'mapping',
        'order'
    ];

    protected $casts = [
        'options' => 'array',
        'required' => 'boolean'
    ];

    /**
     * Override fill to avoid ApiModel calling options() method
     */
    public function fill(array $attributes = [])
    {
        foreach ($attributes as $key => $value) {
            if ($this->isFillable($key)) {
                $this->setAttribute($key, $value);
            }
        }
        return $this;
    }
}
