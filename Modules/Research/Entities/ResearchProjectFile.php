<?php

namespace Modules\Research\Entities;

use App\Models\BaseModel;
use App\Models\User;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class ResearchProjectFile extends BaseModel
{
    protected $table = 'research_project_files';

    protected $fillable = [
        'research_project_id',
        'user_id',
        'filename',
        'hashname',
        'size',
        'external_link',
        'download_requires_payment',
        'title',
        'description',
        'cover_image',
        'category'
    ];

    protected $appends = ['file_url', 'icon', 'cover_image_url'];

    public function getFileUrlAttribute()
    {
        return asset_url_local_s3('research-files/' . $this->research_project_id . '/' . $this->hashname);
    }

    public function getCoverImageUrlAttribute()
    {
        if ($this->cover_image) {
            return asset_url_local_s3('research-files/' . $this->research_project_id . '/' . $this->cover_image);
        }
        return 'https://via.placeholder.com/200x300.png?text=No+Cover'; // Default placeholder
    }

    public function project(): BelongsTo
    {
        return $this->belongsTo(ResearchProject::class, 'research_project_id');
    }

    public function uploader(): BelongsTo
    {
        return $this->belongsTo(User::class, 'user_id');
    }
}
