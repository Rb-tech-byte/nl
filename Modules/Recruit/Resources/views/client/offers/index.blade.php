@extends('layouts.app')

@section('content')
    <div class="content-wrapper">
        <div class="d-flex flex-column w-tables rounded mt-3 bg-white">

            <!-- Statistics -->
            <div class="row mb-4 px-4 pt-4">
                <div class="col-md-4">
                    <x-cards.widget :title="__('recruit::modules.client.totalApplications')" 
                                    :value="$totalOffers"
                                    icon="file-signature" />
                </div>
                <div class="col-md-4">
                    <x-cards.widget :title="__('recruit::modules.client.pendingOffers')" 
                                    :value="$pendingOffers"
                                    icon="clock" 
                                    :iconColor="'text-warning'" />
                </div>
                <div class="col-md-4">
                    <x-cards.widget :title="__('recruit::modules.client.acceptedOffers')" 
                                    :value="$acceptedOffers"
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
