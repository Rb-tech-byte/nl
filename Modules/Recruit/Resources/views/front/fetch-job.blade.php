@forelse($locations as $locationData)
    @if(!is_null($locationData->job))
        <div class="job-card job-opening-card" role="button" tabindex="0" onclick="openJobDetail({{$locationData->job->id}}, {{ $locationData->company_address_id }})" onkeydown="if(event.key === 'Enter' || event.key === ' ') { event.preventDefault(); this.click(); }">
            <input type="hidden" name="job_id{{$locationData->job->id}}" id="job_id" value="{{ $locationData->job->id }}">
            
            <div class="d-flex justify-content-between align-items-start">
                <div class="flex-grow-1">
                    <h5 class="job-card-title">{{ $locationData->job->title }}</h5>
                    <div class="text-muted f-13 mb-2">
                        <i class="fa fa-map-marker-alt text-primary mr-1"></i> {{ ucwords($locationData->location->location) }}
                    </div>
                </div>
                @if(isset($appliedJobIds) && in_array($locationData->job->id, $appliedJobIds))
                    <span class="badge-applied">
                        <i class="fa fa-check-circle"></i> Applied
                    </span>
                @endif
            </div>

            <div class="job-badges mt-2">
                <span class="badge badge-light border text-dark-grey mr-1"><i class="fa fa-briefcase mr-1 text-muted"></i> {{ $locationData->job->jobType->job_type }}</span>
                <span class="badge badge-light border text-dark-grey"><i class="fa fa-layer-group mr-1 text-muted"></i> {{ $locationData->job->team->team_name }}</span>
            </div>

            <div class="d-block d-sm-none mt-3">
                <a class="btn btn-sm btn-light border btn-block mb-2" data-job-id="{{ $locationData->job->id }}" data-location-id="{{ $locationData->company_address_id }}" id="job-details-show">@lang('recruit::modules.joboffer.jobDetails')</a>
                
                @if(isset($appliedJobIds) && in_array($locationData->job->id, $appliedJobIds))
                    <button class="btn btn-sm btn-secondary btn-block" disabled>
                        <i class="fa fa-check mr-1"></i> Already Applied
                    </button>
                @else
                    <a href="{{ route('job_apply',[$locationData->job->slug, $locationData->location->id, $locationData->job->company->hash]) }}" class="btn btn-sm btn-primary btn-block">
                        <i class="fa fa-paper-plane mr-1"></i> @lang('recruit::modules.front.apply')
                    </a>
                @endif
            </div>
        </div>
    @endif
@empty
    <x-cards.no-record icon="list" :message="__('recruit::messages.noOpenings')"/>
@endforelse
