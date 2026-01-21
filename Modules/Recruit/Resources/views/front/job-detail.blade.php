<div class="job-right position-relative">
    <div class="job-detail-header sticky-top">
        <div class="d-flex justify-content-between align-items-start">
            <div>
                 <h2 class="job-detail-title">{{ $job->title }}</h2>
                 <div class="text-muted mb-2">
                    <i class="fa fa-map-marker-alt text-primary mr-1"></i> {{ $jobLocation->location }}
                    @if ($job->remote_job == 'yes')
                        <span class="badge badge-light border ml-2 text-dark-grey">@lang('recruit::modules.front.remoteJob')</span>
                    @endif
                 </div>
            </div>
            
            <div class="dropdown">
                <button class="btn btn-light border dropdown-toggle btn-sm" type="button" id="shareDropdown" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                    <i class="fa fa-share-alt mr-1"></i> @lang('app.share')
                </button>
                <div class="dropdown-menu dropdown-menu-right" aria-labelledby="shareDropdown">
                    <a class="dropdown-item" target="_blank" href='https://wa.me/?text={{ route('job_apply',[$job->slug, $jobLocation->id, $company->hash]) }}'>
                        <i class="fab fa-whatsapp text-success mr-2"></i> @lang('recruit::modules.front.shareOnWhatsapp')
                    </a>
                    <a class="dropdown-item btn-copy" href="javascript:;" data-clipboard-text="{{ route('job_apply',[$job->slug, $jobLocation->id, $company->hash]) }}">
                        <i class="fa fa-copy text-primary mr-2"></i> @lang('recruit::modules.front.copyLink')
                    </a>
                </div>
            </div>
        </div>

        <div class="mt-4 d-flex align-items-center justify-content-between">
             <div class="d-flex align-items-center">
                 <div class="mr-4">
                     <small class="text-uppercase text-muted font-weight-bold d-block mb-1">@lang('recruit::app.job.workexperience')</small>
                     <span class="font-weight-bold"><i class="fa fa-briefcase text-primary mr-1"></i> {{ $job->workExperience->work_experience }}</span>
                 </div>
                 @if($job->disclose_salary == 'yes')
                 <div>
                     <small class="text-uppercase text-muted font-weight-bold d-block mb-1">@lang('recruit::modules.job.salary')</small>
                     <span class="font-weight-bold text-dark">
                        @if($job->pay_type == 'Starting')
                            {{ currency_format($job->start_amount, $job->currency->id) }}
                        @elseif ($job->pay_type == 'Maximum')
                            {{ currency_format($job->start_amount, $job->currency->id) }}
                        @elseif ($job->pay_type == 'Exact Amount')
                            {{ currency_format($job->start_amount, $job->currency->id) }}
                        @elseif ($job->pay_type == 'Range')
                            {{ currency_format($job->start_amount, $job->currency->id) }} - {{ currency_format($job->end_amount, $job->currency->id) }}
                        @endif
                     </span>
                 </div>
                 @endif
             </div>

             @if($job->slug != null || $jobLocation->id != null)
                <a href="{{ route('job_apply',[$job->slug, $jobLocation->id, $company->hash]) }}" class="btn btn-primary px-4 py-2 shadow-sm">
                    @lang('recruit::modules.front.apply') <i class="fa fa-arrow-right ml-2"></i>
                </a>
            @endif
        </div>
    </div>

    <input type="hidden" name="location_id{{$jobLocation->id}}" id="location_id" value="{{ $jobLocation->id }}">
    
    <div class="p-4">
        @if(count($job->skills) > 0)
        <div class="mb-4">
            <h5 class="font-weight-bold mb-3">@lang('recruit::modules.front.skill')</h5>
            <div class="d-flex flex-wrap">
                @foreach ($job->skills as $job_skill)
                    <span class="badge badge-light border p-2 mr-2 mb-2 f-14">{{ $job_skill->skill->name }}</span>
                @endforeach
            </div>
        </div>
        @endif

        @if($job->job_description)
            <div class="mb-4">
                <h5 class="font-weight-bold mb-3">@lang('recruit::modules.front.description')</h5>
                <div class="text-dark-grey text-justify" style="line-height: 1.8;">
                    {!! nl2br($job->job_description ?? '--') !!}
                </div>
            </div>
        @endif
        
        <div class="text-center mt-5 mb-3">
            @if(isset($appliedJobIds) && in_array($job->id, $appliedJobIds))
                <button class="btn btn-apply-disabled btn-lg px-5 shadow" disabled>
                    <i class="fa fa-check-circle mr-2"></i> Already Applied
                </button>
                <p class="text-muted mt-2 f-14">You have already submitted an application for this position</p>
            @else
                <a href="{{ route('job_apply',[$job->slug, $jobLocation->id, $company->hash]) }}" class="btn btn-primary btn-lg px-5 shadow">
                    <i class="fa fa-paper-plane mr-2"></i> @lang('recruit::modules.front.apply')
                </a>
            @endif
        </div>
    </div>

</div>
