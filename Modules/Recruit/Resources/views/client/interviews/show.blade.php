@extends('layouts.app')

@push('styles')
    <style>
        .interview-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2rem;
            border-radius: 12px;
            margin-bottom: 2rem;
        }
        .interviewer-card {
            background: #f8fafc;
            border-radius: 8px;
            padding: 1rem;
            margin-bottom: 1rem;
        }
    </style>
@endpush

@section('content')
    <div class="content-wrapper">
        <div class="d-flex flex-column w-tables rounded mt-3 bg-white">
            
            <!-- Interview Header -->
            <div class="interview-header">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <h3 class="mb-2">{{ $interview->stage->name ?? __('recruit::modules.interviewSchedule.interview') }}</h3>
                        <p class="mb-0 opacity-75">
                            <i class="fa fa-briefcase mr-2"></i>
                            {{ $interview->jobApplication->job->title }}
                        </p>
                    </div>
                    <a href="{{ route('client.jobs.interviews') }}" class="btn btn-light">
                        <i class="fa fa-arrow-left mr-2"></i> @lang('app.back')
                    </a>
                </div>
            </div>

            <x-cards.data>
                
                <div class="row">
                    <!-- Left Column -->
                    <div class="col-md-8">
                        
                        <!-- Interview Details -->
                        <div class="mb-4">
                            <h5 class="f-18 f-w-500 mb-3">
                                <i class="fa fa-calendar text-primary mr-2"></i>
                                @lang('recruit::modules.interviewSchedule.interviewDetails')
                            </h5>
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="f-12 text-muted">@lang('recruit::modules.interviewSchedule.scheduleDateTime')</label>
                                    <p class="f-16 font-weight-bold">
                                        <i class="fa fa-clock text-primary mr-2"></i>
                                        {{ \Carbon\Carbon::parse($interview->interview_date_time)->format(company()->date_format . ' ' . company()->time_format) }}
                                    </p>
                                </div>
                                
                                <div class="col-md-6 mb-3">
                                    <label class="f-12 text-muted">@lang('recruit::modules.interviewSchedule.interviewType')</label>
                                    <p class="f-16">
                                        @if($interview->video_type == 'zoom')
                                            <i class="fa fa-video text-primary mr-2"></i> Zoom
                                        @elseif($interview->video_type == 'other')
                                            <i class="fa fa-link text-primary mr-2"></i> {{ __('recruit::modules.interviewSchedule.other') }}
                                        @else
                                            <i class="fa fa-building text-primary mr-2"></i> {{ __('app.inPerson') }}
                                        @endif
                                    </p>
                                </div>
                            </div>

                            @if($interview->meeting_link)
                                <div class="alert alert-info">
                                    <i class="fa fa-info-circle mr-2"></i>
                                    <strong>@lang('recruit::modules.interviewSchedule.link'):</strong>
                                    <a href="{{ $interview->meeting_link }}" target="_blank" class="alert-link">
                                        {{ $interview->meeting_link }}
                                    </a>
                                </div>
                            @endif

                            @if($interview->comment)
                                <div class="mb-3">
                                    <label class="f-12 text-muted">@lang('recruit::modules.interviewSchedule.comment')</label>
                                    <div class="bg-light p-3 rounded">
                                        {!! nl2br($interview->comment) !!}
                                    </div>
                                </div>
                            @endif
                        </div>

                        <!-- Interviewers -->
                        @if($interview->employees->count() > 0)
                            <div class="mb-4">
                                <h5 class="f-18 f-w-500 mb-3">
                                    <i class="fa fa-users text-primary mr-2"></i>
                                    @lang('recruit::modules.interviewSchedule.interviewer')
                                </h5>
                                
                                @foreach($interview->employees as $employee)
                                    <div class="interviewer-card">
                                        <div class="d-flex align-items-center">
                                            <img src="{{ $employee->image_url }}" 
                                                 class="rounded-circle mr-3" 
                                                 width="50" 
                                                 height="50"
                                                 alt="{{ $employee->name }}">
                                            <div>
                                                <h6 class="mb-1">{{ $employee->name }}</h6>
                                                <p class="mb-0 f-13 text-muted">
                                                    <i class="fa fa-envelope mr-1"></i> {{ $employee->email }}
                                                </p>
                                            </div>
                                        </div>
                                    </div>
                                @endforeach
                            </div>
                        @endif

                    </div>

                    <!-- Right Column -->
                    <div class="col-md-4">
                        
                        <!-- Status -->
                        <x-cards.data :title="__('app.status')">
                            <div class="text-center py-3">
                                @php
                                    $now = now();
                                    $interviewTime = \Carbon\Carbon::parse($interview->interview_date_time);
                                    $isUpcoming = $interviewTime->isFuture();
                                @endphp
                                
                                @if($isUpcoming)
                                    <div class="mb-3">
                                        <i class="fa fa-clock f-40 text-primary"></i>
                                    </div>
                                    <h5 class="text-primary">@lang('recruit::modules.interviewSchedule.awaiting')</h5>
                                    <p class="f-12 text-muted">
                                        {{ $interviewTime->diffForHumans() }}
                                    </p>
                                @else
                                    <div class="mb-3">
                                        <i class="fa fa-check-circle f-40 text-success"></i>
                                    </div>
                                    <h5 class="text-success">@lang('app.completed')</h5>
                                    <p class="f-12 text-muted">
                                        {{ $interviewTime->diffForHumans() }}
                                    </p>
                                @endif
                            </div>
                        </x-cards.data>

                        <!-- Candidate Info -->
                        <x-cards.data :title="__('recruit::modules.interviewSchedule.candidate')" class="mt-4">
                            <div class="text-center">
                                <h6 class="mb-2">{{ $interview->jobApplication->full_name }}</h6>
                                <p class="f-13 text-muted mb-2">
                                    <i class="fa fa-envelope mr-1"></i> {{ $interview->jobApplication->email }}
                                </p>
                                <p class="f-13 text-muted mb-0">
                                    <i class="fa fa-phone mr-1"></i> {{ $interview->jobApplication->phone }}
                                </p>
                            </div>
                        </x-cards.data>

                    </div>
                </div>

            </x-cards.data>
        </div>
    </div>
@endsection
