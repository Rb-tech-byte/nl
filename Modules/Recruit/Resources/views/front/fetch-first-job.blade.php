@if($job)
<div class="job-detail-header">
    <h2 class="job-detail-title">{{ $job->title }}</h2>
    <div class="job-detail-meta">
        <span>
            <i class="fas fa-building"></i>
            {{ $job->team->team_name ?? '' }}
        </span>
        <span>
            <i class="fas fa-map-marker-alt"></i>
            {{ $jobLocation->location ?? 'Not specified' }}
        </span>
        <span>
            <i class="fas fa-briefcase"></i>
            {{ $job->jobType->job_type ?? '' }}
        </span>
        @if($job->remote_job == 1)
        <span>
            <i class="fas fa-laptop"></i>
            Remote
        </span>
        @endif
    </div>
</div>

<!-- Job Description -->
@if($job->job_description)
<div class="job-section">
    <h3 class="job-section-title">
        <i class="fas fa-file-alt"></i>
        Job Description
    </h3>
    <div class="job-description">
        {!! nl2br(e($job->job_description)) !!}
    </div>
</div>
@endif

<!-- Skills Required -->
@if($job->skills && $job->skills->count() > 0)
<div class="job-section">
    <h3 class="job-section-title">
        <i class="fas fa-code"></i>
        Skills Required
    </h3>
    <div class="skills-grid">
        @foreach($job->skills as $jobSkill)
            <span class="skill-tag">{{ $jobSkill->skill->name ?? '' }}</span>
        @endforeach
    </div>
</div>
@endif

<!-- Job Requirements -->
@if($job->job_requirement)
<div class="job-section">
    <h3 class="job-section-title">
        <i class="fas fa-check-circle"></i>
        Requirements
    </h3>
    <div class="job-description">
        {!! nl2br(e($job->job_requirement)) !!}
    </div>
</div>
@endif

<!-- Job Details -->
<div class="job-section">
    <h3 class="job-section-title">
        <i class="fas fa-info-circle"></i>
        Job Details
    </h3>
    <div class="row">
        <div class="col-md-6 mb-3">
            <div style="background: #f8fafc; padding: 1rem; border-radius: 12px;">
                <div style="font-size: 0.85rem; color: #64748b; margin-bottom: 0.25rem;">Work Experience</div>
                <div style="font-weight: 600; color: #1e293b;">{{ $job->workExperience->work_experience ?? 'Not specified' }}</div>
            </div>
        </div>
        <div class="col-md-6 mb-3">
            <div style="background: #f8fafc; padding: 1rem; border-radius: 12px;">
                <div style="font-size: 0.85rem; color: #64748b; margin-bottom: 0.25rem;">Total Openings</div>
                <div style="font-weight: 600; color: #1e293b;">{{ $job->total_openings ?? 0 }} {{ $job->total_openings == 1 ? 'Position' : 'Positions' }}</div>
            </div>
        </div>
        @if($job->pay_according && $job->start_amount && $job->end_amount)
        <div class="col-md-12 mb-3">
            <div style="background: linear-gradient(135deg, #ecfdf5, #d1fae5); padding: 1rem; border-radius: 12px; border: 2px solid #6ee7b7;">
                <div style="font-size: 0.85rem; color: #065f46; margin-bottom: 0.25rem;">Salary Range</div>
                <div style="font-weight: 700; color: #047857; font-size: 1.25rem;">
                    {{ currency_format($job->start_amount, $job->currency->id ?? null) }} - 
                    {{ currency_format($job->end_amount, $job->currency->id ?? null) }}
                </div>
                <div style="font-size: 0.85rem; color: #059669;">{{ $job->pay_according }}</div>
            </div>
        </div>
        @endif
    </div>
</div>

<!-- Apply Button -->
<div class="text-center mt-4">
    @php
        $isApplied = isset($appliedJobIds) && in_array($job->id, $appliedJobIds);
    @endphp
    
    @if($isApplied)
        <button class="btn-applied" disabled style="font-size: 1.125rem; padding: 1rem 3rem;">
            <i class="fas fa-check-circle"></i>
            Already Applied
        </button>
        <p style="color: #64748b; margin-top: 1rem; font-size: 0.95rem;">
            You have already submitted an application for this position
        </p>
    @else
        <a href="{{ route('job_apply', [$job->slug, $jobLocation->id ?? 0, $company->hash]) }}" 
           class="btn-apply" 
           style="font-size: 1.125rem; padding: 1rem 3rem; text-decoration: none;">
            <i class="fas fa-paper-plane"></i>
            Apply for this Position
        </a>
    @endif
</div>
@else
<div class="no-results">
    <i class="fas fa-briefcase"></i>
    <h3>No Job Selected</h3>
    <p>Please select a job from the list to view details</p>
</div>
@endif
