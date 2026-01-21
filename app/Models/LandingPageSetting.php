<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class LandingPageSetting extends Model
{
    use HasFactory;

    protected $guarded = ['id'];

    protected $casts = [
        'features' => 'array',
        'services' => 'array',
        'about' => 'array',
        'objectives' => 'array',
        'stats' => 'array',
        'cta' => 'array',
        'navbar_menu' => 'array',
    ];
}
