@extends('layouts.app')

@section('content')
    <div class="content-wrapper">
        <div class="d-flex flex-column w-tables rounded mt-3 bg-white">

            <!-- Statistics -->
            <div class="row mb-4 px-4 pt-4">
                <div class="col-md-6">
                    <x-cards.widget :title="__('recruit::modules.client.upcomingInterviews')" 
                                    :value="$upcomingInterviews"
                                    icon="calendar-check" 
                                    :iconColor="'text-primary'" />
                </div>
                <div class="col-md-6">
                    <x-cards.widget :title="__('recruit::modules.client.completedInterviews')" 
                                    :value="$completedInterviews"
                                    icon="check-circle" 
                                    :iconColor="'text-success'" />
                </div>
            </div>

            {!! $dataTable->table(['class' => 'table table-hover border-0 w-100']) !!}

        </div>
    </div>
@endsection

@push('scripts')
    @include('sections.datatable_js')
@endpush
