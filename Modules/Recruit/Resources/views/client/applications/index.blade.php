@extends('layouts.app')

@section('filter-section')
    <x-filters.filter-box>
        <div class="select-box d-flex py-2 px-lg-2 px-md-2 px-0">
            <p class="mb-0 pr-2 f-14 text-dark-grey d-flex align-items-center">@lang('app.status')</p>
            <div class="select-status">
                <select class="form-control select-picker" name="status" id="status">
                    <option value="all">@lang('app.all')</option>
                    @foreach($applicationsByStatus as $status)
                        <option value="{{ $status->recruit_application_status_id }}">
                            {{ $status->applicationStatus->status }} ({{ $status->count }})
                        </option>
                    @endforeach
                </select>
            </div>
        </div>
    </x-filters.filter-box>
@endsection

@php
$addButtonPermission = false; // Clients can't add applications manually
@endphp

@section('content')
    <div class="content-wrapper">
        <div class="d-flex flex-column w-tables rounded mt-3 bg-white">

            <!-- Statistics -->
            <div class="row mb-4 px-4 pt-4">
                <div class="col-md-4">
                    <x-cards.widget :title="__('recruit::modules.client.totalApplications')" 
                                    :value="$totalApplications"
                                    icon="file-alt" />
                </div>
                @foreach($applicationsByStatus->take(2) as $status)
                    <div class="col-md-4">
                        <x-cards.widget :title="$status->applicationStatus->status" 
                                        :value="$status->count"
                                        icon="check-circle" />
                    </div>
                @endforeach
            </div>

            {!! $dataTable->table(['class' => 'table table-hover border-0 w-100']) !!}

        </div>
    </div>
@endsection

@push('scripts')
    @include('sections.datatable_js')

    <script>
        $('#status').on('change', function() {
            var status = $(this).val();
            var url = "{{ route('client.jobs.applications') }}";
            
            if (status != 'all') {
                url = url + '?status=' + status;
            }
            
            window.LaravelDataTables['client-applications-table'].ajax.url(url).load();
        });
    </script>
@endpush
