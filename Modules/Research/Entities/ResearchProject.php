<?php

namespace Modules\Research\Entities;

use App\Models\BaseModel;
use App\Models\User;
use App\Traits\HasCompany;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class ResearchProject extends BaseModel
{
    use HasFactory, HasCompany;

    protected $table = 'research_projects';

    protected $fillable = [
        'company_id',
        'title', 
        'description', 
        'project_content',
        'start_date', 
        'end_date', 
        'status', 
        'user_id',
        'client_id',
        'price',
        'currency_id',
        'payment_status'
    ];

    protected $casts = [
        'start_date' => 'datetime',
        'end_date' => 'datetime',
    ];

    public function client(): BelongsTo
    {
        return $this->belongsTo(User::class, 'client_id');
    }

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class, 'user_id'); // Project Lead/Creator
    }

    public function files(): HasMany
    {
        return $this->hasMany(ResearchProjectFile::class, 'research_project_id');
    }

    public function comments(): HasMany
    {
        return $this->hasMany(ResearchProjectComment::class, 'research_project_id')->orderBy('created_at', 'asc');
    }
}
