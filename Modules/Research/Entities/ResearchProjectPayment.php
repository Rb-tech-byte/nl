<?php

namespace Modules\Research\Entities;

use App\Models\User;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class ResearchProjectPayment extends Model
{
    use HasFactory;

    protected $fillable = [
        'research_project_id',
        'amount',
        'payment_method',
        'transaction_id',
        'pesapal_tracking_id',
        'pesapal_merchant_reference',
        'status',
        'payment_data',
        'verified_at',
        'verified_by',
    ];

    protected $casts = [
        'amount' => 'decimal:2',
        'payment_data' => 'array',
        'verified_at' => 'datetime',
    ];

    public function project(): BelongsTo
    {
        return $this->belongsTo(ResearchProject::class, 'research_project_id');
    }

    public function verifier(): BelongsTo
    {
        return $this->belongsTo(User::class, 'verified_by');
    }

    public function isSuccessful(): bool
    {
        return $this->status === 'success';
    }
}
