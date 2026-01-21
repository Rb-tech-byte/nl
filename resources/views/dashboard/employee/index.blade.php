@extends('layouts.app')

@push('styles')
@php
    $canUseCalendar = collect([
        $viewEventPermission,
        $viewHolidayPermission,
        $viewTaskPermission,
        $viewTicketsPermission,
        $viewLeavePermission,
    ])->filter(fn ($p) => !is_null($p) && $p !== 'none')->isNotEmpty();
@endphp

@if ($canUseCalendar)
<link rel="stylesheet" href="{{ asset('vendor/full-calendar/main.min.css') }}" defer>
@endif

<style>
/* Dashboard layout helpers */
.h-200 { max-height: 340px; overflow-y: auto; }
.dashboard-settings { width: 600px; }
@media (max-width: 768px) { .dashboard-settings { width: 300px; } }

/* FullCalendar UI tweaks */
.fc-list-event-graphic { display: none; }
.fc .fc-list-event:hover td { background:#fff!important; color:#000!important; }

/* UI spacing helpers */
.left-3 { margin-right: -22px; }
.clockin-right { margin-right: -10px; }

/* Pagination */
.week-pagination li { margin-right: 5px; z-index: 1; }
.week-pagination li a {
    border-radius: 50%;
    padding: 2px 6px!important;
    font-size: 11px!important;
}
.week-pagination li:first-child .page-link,
.week-pagination li:last-child .page-link {
    border-radius: 50%;
}
</style>
@endpush

@section('content')
<div class="px-4 py-2 emp-dashboard">

{{-- Leave / Holiday Notice --}}
@if ($checkTodayLeave)
    <x-alert type="info" icon="info-circle">
        <a href="{{ route('leaves.show', $checkTodayLeave->id) }}" class="openRightModal text-dark-grey">
            <u>@lang('messages.youAreOnLeave')</u>
        </a>
    </x-alert>
@elseif ($checkTodayHoliday)
    <x-alert type="info" icon="info-circle">
        <a href="{{ route('holidays.show', $checkTodayHoliday->id) }}" class="openRightModal text-dark-grey">
            <u>@lang('messages.holidayToday')</u>
        </a>
    </x-alert>
@endif

{{-- Admin Cron --}}
@if (in_array('admin', user_roles()))
    <x-cron-message :modal="true"/>
@endif

{{-- Header --}}
<div class="d-flex flex-wrap align-items-center py-2">
    <h3 class="heading-h3 f-21 font-weight-bold mb-0">
        @lang('app.welcome') {{ $user->name }}
    </h3>

    {{-- Clock --}}
    <div class="ml-auto d-flex align-items-center clock-in-out">
        <input type="hidden" id="current-latitude">
        <input type="hidden" id="current-longitude">

        <p class="mb-0 text-right f-18 font-weight-bold text-dark-grey">
            <span id="dashboard-clock">
                {{ now(company()->timezone)->translatedFormat(company()->time_format) }}
                <span class="f-10 font-weight-normal">
                    {{ now(company()->timezone)->translatedFormat('l') }}
                </span>
            </span>

            @if ($currentClockIn)
                <span class="f-11 text-lightest d-block">
                    @lang('app.clockInAt') –
                    {{ $currentClockIn->clock_in_time->timezone(company()->timezone)->translatedFormat(company()->time_format) }}
                </span>
            @endif
        </p>

        {{-- Clock Buttons --}}
        @include('dashboard.employee.partials.clock-buttons')
    </div>
</div>

{{-- Dashboard Body --}}
<div class="row emp-dash-detail">

{{-- LEFT COLUMN --}}
@if (count(array_intersect(['profile','shift_schedule','birthday','notices'], $activeWidgets)))
<div class="col-xl-5">
    <div class="row">

        @includeWhen(in_array('profile', $activeWidgets), 'dashboard.employee.widgets.profile')
        @includeWhen($myActiveTimer, 'dashboard.employee.widgets.active_timer')

        @include('dashboard.employee.widgets.shift_schedule')
        @include('dashboard.employee.widgets.birthday')
        @include('dashboard.employee.widgets.appreciation')
        @include('dashboard.employee.widgets.leave')
        @include('dashboard.employee.widgets.work_from_home')
        @include('dashboard.employee.widgets.work_anniversary')
        @include('dashboard.employee.widgets.notice-period')
        @include('dashboard.employee.widgets.probation')
        @include('dashboard.employee.widgets.internship')
        @include('dashboard.employee.widgets.contract')

    </div>
</div>
@endif

{{-- RIGHT COLUMN --}}
<div class="col-xl-7">
    <div class="row mb-3">
        @include('dashboard.employee.widgets.tasks')
        @include('dashboard.employee.widgets.projects')
        @include('dashboard.employee.widgets.follow_ups')
        @include('dashboard.employee.widgets.lead')
        @include('dashboard.employee.widgets.week_timelog')
        @include('dashboard.employee.widgets.documents')
    </div>

    @include('dashboard.employee.widgets.my_tasks')
    @include('dashboard.employee.widgets.tickets')
    @include('dashboard.employee.widgets.my_calendar')
    @include('dashboard.employee.widgets.notices')
</div>

</div>
</div>
@endsection
