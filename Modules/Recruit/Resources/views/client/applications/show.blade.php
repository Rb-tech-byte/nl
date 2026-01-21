@extends('layouts.app')

@push('styles')
    <style>
        .application-timeline {
            position: relative;
            padding-left: 30px;
        }
        .application-timeline::before {
            content: '';
            position: absolute;
            left: 10px;
            top: 0;
            bottom: 0;
            width: 2px;
            background: #e2e8f0;
        }
        .timeline-item {
            position: relative;
            padding-bottom: 2rem;
        }
        .timeline-dot {
            position: absolute;
            left: -24px;
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background: var(--primary-color);
            border: 3px solid white;
            box-shadow: 0 0 0 3px #e2e8f0;
        }
    </style>
@endpush

@section('content')
    <div class="content-wrapper">
        <div class="d-flex flex-column w-tables rounded mt-3 bg-white">
            
            <x-cards.data>
                <x-slot name="action">
                    <a href="{{ route('client.jobs.applications') }}" class="btn btn-secondary btn-sm">
                        <i class="fa fa-arrow-left mr-2"></i> @lang('app.back')
                    </a>
                </x-slot>

                <div class="row">
                    <!-- Left Column - Application Details -->
                    <div class="col-md-8">
                        
                        <!-- Header -->
                        <div class="mb-4 pb-4 border-bottom">
                            <h4 class="f-21 f-w-500 mb-3">{{ $application->full_name }}</h4>
                            <div class="row">
                                <div class="col-md-6">
                                    <p class="mb-2">
                                        <i class="fa fa-envelope text-primary mr-2"></i>
                                        <a href="mailto:{{ $application->email }}">{{ $application->email }}</a>
                                    </p>
                                    <p class="mb-2">
                                        <i class="fa fa-phone text-primary mr-2"></i>
                                        {{ $application->phone }}
                                    </p>
                                </div>
                                <div class="col-md-6">
                                    <p class="mb-2">
                                        <i class="fa fa-briefcase text-primary mr-2"></i>
                                        {{ $application->job->title }}
                                    </p>
                                    <p class="mb-2">
                                        <i class="fa fa-map-marker-alt text-primary mr-2"></i>
                                        {{ $application->location->location ?? '--' }}
                                    </p>
                                </div>
                            </div>
                        </div>

                        <!-- Personal Information -->
                        <div class="mb-4">
                            <h5 class="f-18 f-w-500 mb-3">@lang('recruit::modules.front.personalInformation')</h5>
                            <div class="row">
                                @if($application->gender)
                                    <div class="col-md-6 mb-3">
                                        <label class="f-12 text-muted">@lang('recruit::modules.jobApplication.gender')</label>
                                        <p class="f-14">{{ ucfirst($application->gender) }}</p>
                                    </div>
                                @endif
                                @if($application->date_of_birth)
                                    <div class="col-md-6 mb-3">
                                        <label class="f-12 text-muted">@lang('recruit::modules.jobApplication.dateOfBirth')</label>
                                        <p class="f-14">{{ \Carbon\Carbon::parse($application->date_of_birth)->format(company()->date_format) }}</p>
                                    </div>
                                @endif
                                @if($application->total_experience)
                                    <div class="col-md-6 mb-3">
                                        <label class="f-12 text-muted">@lang('recruit::modules.jobApplication.experience')</label>
                                        <p class="f-14">{{ $application->total_experience }} @lang('recruit::modules.jobApplication.years')</p>
                                    </div>
                                @endif
                                @if($application->current_location)
                                    <div class="col-md-6 mb-3">
                                        <label class="f-12 text-muted">@lang('recruit::modules.jobApplication.currentLocation')</label>
                                        <p class="f-14">{{ $application->current_location }}</p>
                                    </div>
                                @endif
                            </div>
                        </div>

                        <!-- Skills -->
                        @if($application->skills->count() > 0)
                            <div class="mb-4">
                                <h5 class="f-18 f-w-500 mb-3">@lang('recruit::modules.jobApplication.skills')</h5>
                                <div class="d-flex flex-wrap gap-2">
                                    @foreach($application->skills as $skill)
                                        <span class="badge badge-light border f-14 px-3 py-2">
                                            {{ $skill->skill->name }}
                                        </span>
                                    @endforeach
                                </div>
                            </div>
                        @endif

                        <!-- Cover Letter -->
                        @if($application->cover_letter)
                            <div class="mb-4">
                                <h5 class="f-18 f-w-500 mb-3">@lang('recruit::modules.jobApplication.coverLetter')</h5>
                                <div class="bg-light p-3 rounded" style="line-height: 1.8;">
                                    {!! nl2br($application->cover_letter) !!}
                                </div>
                            </div>
                        @endif

                        <!-- Resume -->
                        @if($application->files->count() > 0)
                            <div class="mb-4">
                                <h5 class="f-18 f-w-500 mb-3">@lang('recruit::modules.front.resume')</h5>
                                @foreach($application->files as $file)
                                    <a href="{{ route('application-file.download', $file->id) }}" 
                                       class="btn btn-light border mb-2" target="_blank">
                                        <i class="fa fa-file-pdf text-danger mr-2"></i>
                                        {{ $file->filename }}
                                    </a>
                                @endforeach
                            </div>
                        @endif

                    </div>

                    <!-- Right Column - Status & Timeline -->
                    <div class="col-md-4">
                        
                        <!-- Current Status -->
                        <x-cards.data :title="__('app.status')">
                            <div class="text-center py-3">
                                <div class="mb-3">
                                    <span class="badge badge-pill f-16 px-4 py-2" 
                                          style="background-color: {{ $application->applicationStatus->color }}">
                                        {{ $application->applicationStatus->status }}
                                    </span>
                                </div>
                                <p class="f-12 text-muted mb-0">
                                    @lang('recruit::modules.jobApplication.appliedAt'): 
                                    {{ $application->created_at->format(company()->date_format) }}
                                </p>
                            </div>
                        </x-cards.data>

                        <!-- Application Info -->
                        <x-cards.data :title="__('recruit::modules.jobApplication.additionalDetails')" class="mt-4">
                            @if($application->current_ctc)
                                <div class="mb-3">
                                    <label class="f-12 text-muted">@lang('recruit::modules.jobApplication.currentCtc')</label>
                                    <p class="f-14 font-weight-bold">{{ currency_format($application->current_ctc, $application->job->currency->id) }}</p>
                                </div>
                            @endif
                            @if($application->expected_ctc)
                                <div class="mb-3">
                                    <label class="f-12 text-muted">@lang('recruit::modules.jobApplication.expectedCtc')</label>
                                    <p class="f-14 font-weight-bold">{{ currency_format($application->expected_ctc, $application->job->currency->id) }}</p>
                                </div>
                            @endif
                            @if($application->notice_period)
                                <div class="mb-3">
                                    <label class="f-12 text-muted">@lang('recruit::modules.jobApplication.noticePeriod')</label>
                                    <p class="f-14">{{ $application->notice_period }} @lang('recruit::modules.jobApplication.days')</p>
                                </div>
                            @endif
                        </x-cards.data>

                    </div>
                </div>

            </x-cards.data>
        </div>
    </div>
@endsection
