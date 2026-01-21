@extends('layouts.app')

@push('styles')
    <style>
        .offer-header {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            padding: 2rem;
            border-radius: 12px;
            margin-bottom: 2rem;
        }
        .salary-component {
            background: #f8fafc;
            border-radius: 8px;
            padding: 1rem;
            margin-bottom: 0.5rem;
        }
    </style>
@endpush

@section('content')
    <div class="content-wrapper">
        <div class="d-flex flex-column w-tables rounded mt-3 bg-white">
            
            <!-- Offer Header -->
            <div class="offer-header">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <h3 class="mb-2">@lang('recruit::modules.offerletter.offerDetails')</h3>
                        <p class="mb-0 opacity-75">
                            <i class="fa fa-briefcase mr-2"></i>
                            {{ $offer->job->title }}
                        </p>
                    </div>
                    <div class="text-right">
                        <a href="{{ route('client.jobs.offers') }}" class="btn btn-light mr-2">
                            <i class="fa fa-arrow-left mr-2"></i> @lang('app.back')
                        </a>
                        @if($offer->status == 'pending')
                            <a href="{{ route('front.job-offer-letter', $offer->hash) }}" 
                               class="btn btn-success" target="_blank">
                                <i class="fa fa-file-signature mr-2"></i> @lang('recruit::modules.offerletter.respond')
                            </a>
                        @endif
                    </div>
                </div>
            </div>

            <x-cards.data>
                
                <div class="row">
                    <!-- Left Column -->
                    <div class="col-md-8">
                        
                        <!-- Job Details -->
                        <div class="mb-4">
                            <h5 class="f-18 f-w-500 mb-3">
                                <i class="fa fa-briefcase text-primary mr-2"></i>
                                @lang('recruit::modules.joboffer.jobDetails')
                            </h5>
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="f-12 text-muted">@lang('recruit::modules.job.jobTitle')</label>
                                    <p class="f-16 font-weight-bold">{{ $offer->job->title }}</p>
                                </div>
                                
                                <div class="col-md-6 mb-3">
                                    <label class="f-12 text-muted">@lang('recruit::modules.joboffer.designation')</label>
                                    <p class="f-16">{{ $offer->job_title ?? $offer->job->title }}</p>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label class="f-12 text-muted">@lang('recruit::modules.joboffer.joiningDate')</label>
                                    <p class="f-16">
                                        {{ \Carbon\Carbon::parse($offer->expected_joining_date)->format(company()->date_format) }}
                                    </p>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label class="f-12 text-muted">@lang('recruit::modules.joboffer.lastDate')</label>
                                    <p class="f-16">
                                        {{ \Carbon\Carbon::parse($offer->offer_expiry_date)->format(company()->date_format) }}
                                    </p>
                                </div>
                            </div>
                        </div>

                        <!-- Salary Details -->
                        <div class="mb-4">
                            <h5 class="f-18 f-w-500 mb-3">
                                <i class="fa fa-money-bill-wave text-primary mr-2"></i>
                                @lang('recruit::modules.joboffer.salaryStructure')
                            </h5>
                            
                            <div class="salary-component">
                                <div class="d-flex justify-content-between align-items-center">
                                    <span class="font-weight-bold">@lang('recruit::modules.joboffer.offerPer')</span>
                                    <span class="f-18 font-weight-bold text-success">
                                        {{ currency_format($offer->compensation_amount, $offer->job->currency->id) }}
                                    </span>
                                </div>
                                @if($offer->pay_cycle)
                                    <div class="f-12 text-muted mt-1">
                                        {{ ucfirst($offer->pay_cycle) }}
                                    </div>
                                @endif
                            </div>
                        </div>

                    </div>

                    <!-- Right Column -->
                    <div class="col-md-4">
                        
                        <!-- Status -->
                        <x-cards.data :title="__('app.status')">
                            <div class="text-center py-3">
                                @php
                                    $statusConfig = [
                                        'pending' => ['icon' => 'clock', 'color' => 'warning', 'text' => 'Pending'],
                                        'accept' => ['icon' => 'check-circle', 'color' => 'success', 'text' => 'Accepted'],
                                        'decline' => ['icon' => 'times-circle', 'color' => 'danger', 'text' => 'Declined'],
                                        'withdraw' => ['icon' => 'ban', 'color' => 'secondary', 'text' => 'Withdrawn']
                                    ];
                                    $config = $statusConfig[$offer->status] ?? $statusConfig['pending'];
                                @endphp
                                
                                <div class="mb-3">
                                    <i class="fa fa-{{ $config['icon'] }} f-40 text-{{ $config['color'] }}"></i>
                                </div>
                                <h5 class="text-{{ $config['color'] }}">{{ $config['text'] }}</h5>
                                
                                @if($offer->status == 'pending')
                                    @php
                                        $expiryDate = \Carbon\Carbon::parse($offer->offer_expiry_date);
                                        $daysLeft = now()->diffInDays($expiryDate, false);
                                    @endphp
                                    @if($daysLeft > 0)
                                        <p class="f-12 text-muted">
                                            {{ $daysLeft }} {{ __('app.days') }} {{ __('app.left') }}
                                        </p>
                                    @else
                                        <p class="f-12 text-danger">
                                            @lang('app.expired')
                                        </p>
                                    @endif
                                @endif
                            </div>
                        </x-cards.data>

                        <!-- Candidate Info -->
                        <x-cards.data :title="__('recruit::modules.joboffer.candidateDetails')" class="mt-4">
                            <div>
                                <h6 class="mb-2">{{ $offer->jobApplication->full_name }}</h6>
                                <p class="f-13 text-muted mb-2">
                                    <i class="fa fa-envelope mr-1"></i> {{ $offer->jobApplication->email }}
                                </p>
                                <p class="f-13 text-muted mb-0">
                                    <i class="fa fa-phone mr-1"></i> {{ $offer->jobApplication->phone }}
                                </p>
                            </div>
                        </x-cards.data>

                    </div>
                </div>

            </x-cards.data>
        </div>
    </div>
@endsection
