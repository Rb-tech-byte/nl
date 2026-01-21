<div class="card border-0 b-shadow-4 mb-3 e-d-info">
    <div class="card-header bg-white border-bottom-0 text-capitalize">
        <h4 class="f-18 f-w-500 mb-0">@lang('modules.projects.activeTimers')</h4>
    </div>
    <div class="card-body pt-2">
        <div class="row">
            <div class="col-12">
                 @if($myActiveTimer->task)
                    <h5 class="f-w-500 mb-2">{{ $myActiveTimer->task->heading }}</h5>
                 @elseif($myActiveTimer->project)
                     <h5 class="f-w-500 mb-2">{{ $myActiveTimer->project->project_name }}</h5>
                 @endif

                 @if($myActiveTimer->memo)
                    <p class="text-lightest">{{ $myActiveTimer->memo }}</p>
                 @endif
                 
                 <div class="timer-text f-21 font-weight-bold text-primary my-3">
                    <span id="active-timer">{{ $myActiveTimer->timer_start_time->diffForHumans() }}</span>
                 </div>

                 <a href="{{ route('timelogs.index') }}" class="btn btn-primary btn-sm rounded">@lang('app.view')</a>
            </div>
        </div>
    </div>
</div>
