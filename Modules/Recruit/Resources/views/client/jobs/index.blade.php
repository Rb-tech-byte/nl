@extends('layouts.app')

@push('styles')
    <style>
        .job-opening-card {
            transition: all 0.3s ease;
            border-left: 3px solid transparent;
        }
        .job-opening-card:hover {
            border-left-color: var(--primary-color);
            transform: translateX(5px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        .stats-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 12px;
            padding: 1.5rem;
        }
        .stats-card.secondary {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        }
        .badge-remote {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            color: white;
        }
    </style>
@endpush

@section('content')
    <div class="content-wrapper">
        <div class="d-flex flex-column w-tables rounded mt-3 bg-white">
            
            <x-cards.data :title="__('recruit::modules.client.jobOpenings')">
                
                <!-- Statistics -->
                <div class="row mb-4">
                    <div class="col-md-6">
                        <div class="stats-card">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="mb-1 text-white-50">@lang('recruit::modules.front.totalOpenings')</h6>
                                    <h2 class="mb-0 font-weight-bold">{{ $totalOpenings }}</h2>
                                </div>
                                <div class="f-40">
                                    <i class="fa fa-briefcase"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="stats-card secondary">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="mb-1 text-white-50">@lang('app.positions')</h6>
                                    <h2 class="mb-0 font-weight-bold">{{ $totalPositions }}</h2>
                                </div>
                                <div class="f-40">
                                    <i class="fa fa-users"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Job Listings -->
                <div class="row">
                    @forelse($openJobs as $job)
                        <div class="col-md-6 mb-4">
                            <x-cards.data class="job-opening-card h-100">
                                <div class="d-flex justify-content-between align-items-start mb-3">
                                    <div class="flex-grow-1">
                                        <h5 class="f-18 f-w-500 mb-2">
                                            <a href="{{ route('client.jobs.show', $job->id) }}" class="text-dark">
                                                {{ $job->title }}
                                            </a>
                                            @if(in_array($job->id, $appliedJobIds))
                                                <span class="badge badge-success ml-2">
                                                    <i class="fa fa-check-circle mr-1"></i> @lang('recruit::modules.front.applied')
                                                </span>
                                            @endif
                                        </h5>
                                        <div class="text-muted f-13">
                                            <i class="fa fa-building mr-1"></i> {{ $job->team->team_name }}
                                        </div>
                                    </div>
                                    @if($job->remote_job == 1)
                                        <span class="badge badge-remote">
                                            <i class="fa fa-laptop mr-1"></i> @lang('recruit::modules.front.remoteJob')
                                        </span>
                                    @endif
                                </div>

                                <div class="mb-3">
                                    <div class="d-flex flex-wrap gap-2">
                                        <span class="badge badge-light border f-12">
                                            <i class="fa fa-briefcase mr-1"></i> {{ $job->jobType->job_type }}
                                        </span>
                                        <span class="badge badge-light border f-12">
                                            <i class="fa fa-chart-line mr-1"></i> {{ $job->workExperience->work_experience }}
                                        </span>
                                        <span class="badge badge-light border f-12">
                                            <i class="fa fa-users mr-1"></i> {{ $job->total_openings }} @lang('recruit::modules.front.totalOpenings')
                                        </span>
                                    </div>
                                </div>

                                @if($job->address->count() > 0)
                                    <div class="mb-3">
                                        <i class="fa fa-map-marker-alt text-primary mr-1"></i>
                                        <span class="f-13">{{ $job->address->first()->location }}</span>
                                    </div>
                                @endif

                                @if($job->pay_according && $job->start_amount && $job->end_amount)
                                    <div class="mb-3">
                                        <i class="fa fa-money-bill-wave text-success mr-1"></i>
                                        <span class="f-13 font-weight-bold">
                                            {{ currency_format($job->start_amount, $job->currency->id) }} - 
                                            {{ currency_format($job->end_amount, $job->currency->id) }}
                                        </span>
                                        <span class="f-12 text-muted">/ {{ $job->pay_according }}</span>
                                    </div>
                                @endif

                                <div class="d-flex justify-content-between align-items-center mt-3 pt-3 border-top">
                                    <small class="text-muted">
                                        <i class="fa fa-clock mr-1"></i> 
                                        @lang('app.ends') {{ $job->end_date ? $job->end_date->diffForHumans() : __('recruit::modules.job.noEndDate') }}
                                    </small>
                                    @if(in_array($job->id, $appliedJobIds))
                                        <button class="btn btn-secondary btn-sm" disabled>
                                            <i class="fa fa-check mr-1"></i> @lang('recruit::modules.front.applied')
                                        </button>
                                    @else
                                        <a href="{{ route('client.jobs.show', $job->id) }}" class="btn btn-primary btn-sm">
                                            @lang('app.view') @lang('app.details')
                                        </a>
                                    @endif
                                </div>
                            </x-cards.data>
                        </div>
                    @empty
                        <div class="col-12">
                            <x-cards.no-record icon="briefcase" :message="__('recruit::messages.noOpenings')" />
                        </div>
                    @endforelse
                </div>

            </x-cards.data>
        </div>
    </div>
@endsection
