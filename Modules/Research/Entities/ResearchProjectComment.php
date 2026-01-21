<?php

namespace Modules\Research\Entities;

use App\Models\BaseModel;
use App\Models\User;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class ResearchProjectComment extends BaseModel
{
    protected $table = 'research_project_comments';

    protected $fillable = [
        'research_project_id',
        'user_id',
        'comment',
        'type'
    ];

    public function project(): BelongsTo
    {
        return $this->belongsTo(ResearchProject::class, 'research_project_id');
    }

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class, 'user_id');
    }
}
