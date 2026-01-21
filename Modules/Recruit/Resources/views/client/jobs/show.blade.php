@extends('layouts.app')

@push('styles')
    <style>
        .job-detail-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2rem;
            border-radius: 12px;
            margin-bottom: 2rem;
        }
        .skill-badge {
            background: #f0f4ff;
            color: #4f46e5;
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-weight: 500;
        }
        .info-item {
            padding: 1rem;
            background: #f8fafc;
            border-radius: 8px;
            margin-bottom: 1rem;
        }
    </style>
@endpush

@section('content')
    <div class="content-wrapper">
        <div class="d-flex flex-column w-tables rounded mt-3 bg-white">
            
            <!-- Job Header -->
            <div class="job-detail-header">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <h2 class="mb-2">{{ $job->title }}</h2>
                        <div class="d-flex flex-wrap gap-3 mb-3">
                            <span><i class="fa fa-building mr-2"></i>{{ $job->team->team_name }}</span>
                            <span><i class="fa fa-briefcase mr-2"></i>{{ $job->jobType->job_type }}</span>
                            @if($job->address->count() > 0)
                                <span><i class="fa fa-map-marker-alt mr-2"></i>{{ $job->address->first()->location }}</span>
                            @endif
                        </div>
                        @if($job->remote_job == 1)
                            <span class="badge badge-light">
                                <i class="fa fa-laptop mr-1"></i> @lang('recruit::modules.front.remoteJob')
                            </span>
                        @endif
                    </div>
                    <div class="text-right">
                        <a href="{{ route('client.jobs.index') }}" class="btn btn-light">
                            <i class="fa fa-arrow-left mr-2"></i> @lang('app.back')
                        </a>
                    </div>
                </div>
            </div>

            <x-cards.data>
                
                <div class="row">
                    <!-- Left Column -->
                    <div class="col-md-8">
                        
                        <!-- Job Description -->
                        @if($job->job_description)
                            <div class="mb-4">
                                <h5 class="f-18 f-w-500 mb-3">
                                    <i class="fa fa-file-alt text-primary mr-2"></i>
                                    @lang('recruit::modules.front.description')
                                </h5>
                                <div class="text-justify" style="line-height: 1.8;">
                                    {!! nl2br($job->job_description) !!}
                                </div>
                            </div>
                        @endif

                        <!-- Skills Required -->
                        @if($job->skills->count() > 0)
                            <div class="mb-4">
                                <h5 class="f-18 f-w-500 mb-3">
                                    <i class="fa fa-code text-primary mr-2"></i>
                                    @lang('recruit::modules.front.skill')
                                </h5>
                                <div class="d-flex flex-wrap gap-2">
                                    @foreach($job->skills as $skill)
                                        <span class="skill-badge">{{ $skill->skill->name }}</span>
                                    @endforeach
                                </div>
                            </div>
                        @endif

                        <!-- Job Requirements -->
                        @if($job->job_requirement)
                            <div class="mb-4">
                                <h5 class="f-18 f-w-500 mb-3">
                                    <i class="fa fa-check-circle text-primary mr-2"></i>
                                    @lang('recruit::modules.job.jobRequirement')
                                </h5>
                                <div class="text-justify" style="line-height: 1.8;">
                                    {!! nl2br($job->job_requirement) !!}
                                </div>
                            </div>
                        @endif

                    </div>

                    <!-- Right Column -->
                    <div class="col-md-4">
                        
                        <!-- Job Information -->
                        <x-cards.data :title="__('recruit::modules.job.job') . ' ' . __('app.details')">
                            
                            <div class="info-item">
                                <div class="f-12 text-muted mb-1">@lang('recruit::modules.front.totalOpenings')</div>
                                <div class="f-16 font-weight-bold">{{ $job->total_openings }}</div>
                            </div>

                            <div class="info-item">
                                <div class="f-12 text-muted mb-1">@lang('recruit::modules.job.workExperience')</div>
                                <div class="f-16 font-weight-bold">{{ $job->workExperience->work_experience }}</div>
                            </div>

                            @if($job->pay_according && $job->start_amount && $job->end_amount)
                                <div class="info-item">
                                    <div class="f-12 text-muted mb-1">@lang('recruit::modules.front.salaryOffered')</div>
                                    <div class="f-16 font-weight-bold text-success">
                                        {{ currency_format($job->start_amount, $job->currency->id) }} - 
                                        {{ currency_format($job->end_amount, $job->currency->id) }}
                                    </div>
                                    <div class="f-12 text-muted">{{ $job->pay_according }}</div>
                                </div>
                            @endif

                            <div class="info-item">
                                <div class="f-12 text-muted mb-1">@lang('recruit::modules.job.startDate')</div>
                                <div class="f-16 font-weight-bold">{{ $job->start_date->format(company()->date_format) }}</div>
                            </div>

                            <div class="info-item">
                                <div class="f-12 text-muted mb-1">@lang('recruit::modules.job.endDate')</div>
                                <div class="f-16 font-weight-bold">
                                    {{ $job->end_date ? $job->end_date->format(company()->date_format) : __('recruit::modules.job.noEndDate') }}
                                </div>
                            </div>

                        </x-cards.data>

                        <!-- Apply Button -->
                        <div class="mt-4">
                            @if($hasApplied)
                                <div class="alert alert-success">
                                    <i class="fa fa-check-circle mr-2"></i>
                                    <strong>@lang('recruit::modules.front.applied')</strong>
                                    <p class="mb-0 mt-2">@lang('recruit::modules.client.alreadyAppliedMessage')</p>
                                </div>
                                <a href="{{ route('client.jobs.applications') }}" class="btn btn-outline-primary btn-block btn-lg">
                                    <i class="fa fa-list mr-2"></i> @lang('recruit::modules.client.viewMyApplications')
                                </a>
                            @else
                                <a href="{{ route('job_apply', [$job->slug, $job->address->first()->id ?? 0, company()->hash]) }}" 
                                   class="btn btn-primary btn-block btn-lg" target="_blank">
                                    <i class="fa fa-paper-plane mr-2"></i> @lang('recruit::modules.front.apply')
                                </a>
                            @endif
                        </div>

                    </div>
                </div>

            </x-cards.data>
        </div>
    </div>
@endsection
