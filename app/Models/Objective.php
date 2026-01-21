<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Objective extends Model
{
    use HasFactory;

    protected $fillable = [
        'title',
        'slug',
        'description',
        'content',
        'icon',
        'order',
        'is_active',
        'show_on_homepage'
    ];

    protected $casts = [
        'is_active' => 'boolean',
        'show_on_homepage' => 'boolean',
    ];

    protected static function boot()
    {
        parent::boot();

        static::creating(function ($objective) {
            if (empty($objective->slug)) {
                $objective->slug = \Illuminate\Support\Str::slug($objective->title);
            }
        });

        static::updating(function ($objective) {
            if (empty($objective->slug)) {
                $objective->slug = \Illuminate\Support\Str::slug($objective->title);
            }
        });
    }

    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    public function scopeHomepage($query)
    {
        return $query->where('show_on_homepage', true)->where('is_active', true);
    }
}
