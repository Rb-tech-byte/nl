<div class="card border-0 b-shadow-4 mb-3 e-d-info">
    <div class="card-body">
        <div class="col-12 px-0 text-center">
            <div class="user-img mb-2">
                <img src="{{ $user->image_url }}" alt="{{ $user->name }}" class="rounded-circle" height="100" width="100">
            </div>
            <h5 class="f-w-500 mb-0">{{ $user->name }}</h5>
            <p class="mb-0 text-lightest">{{ $user->employeeDetail->designation->name ?? '--' }}</p>
            <p class="mb-0 text-lightest">{{ $user->email }}</p>
             @if ($user->employeeDetail->joining_date)
                <p class="mb-0 text-lightest mt-2">@lang('modules.employees.joiningDate'): {{ $user->employeeDetail->joining_date->translatedFormat(company()->date_format) }}</p>
            @endif
        </div>
    </div>
</div>
