@extends('layouts.app')

@section('content')

    <div class="content-wrapper">
        <div class="d-block d-lg-flex d-md-flex justify-content-between action-bar">
             <h4 class="mb-0 p-1">Edit Library File</h4>
        </div>

        <div class="card bg-white border-0 b-shadow-4 mt-4">
            @include('research::library.ajax.edit')
        </div>
    </div>

@endsection

@push('styles')
<style>
    /* Adjust modal styles when used in full page */
    .content-wrapper .modal-header {
        display: none; 
    }
    .content-wrapper .modal-body {
        padding: 20px;
    }
    .content-wrapper .modal-footer {
        padding: 20px;
        background: none;
        border-top: 1px solid #eee;
    }
    .content-wrapper .close {
        display: none;
    }
</style>
@endpush
