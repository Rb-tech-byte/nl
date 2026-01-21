@if(in_array('attendance', $modules))
    @if (is_null($currentClockIn))
        @if (is_null($checkTodayLeave) && is_null($checkTodayHoliday) && isset($cannotLogin) && !$cannotLogin)
            <a href="javascript:;" class="btn-primary rounded f-14 p-2 ml-3" id="clock-in">
                <i class="fa fa-plus mr-1"></i> @lang('modules.attendance.clock_in')
            </a>
        @endif
    @else
        <a href="javascript:;" class="btn-danger rounded f-14 p-2 ml-3" id="clock-out">
            <i class="fa fa-sign-out-alt mr-1"></i> @lang('modules.attendance.clock_out')
        </a>
    @endif
@endif
