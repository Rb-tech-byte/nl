@extends('layouts.app')

@push('styles')
<style>
    .library-card {
        transition: transform 0.2s;
        height: 100%;
    }
    .library-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 20px rgba(0,0,0,0.1) !important;
    }
    .book-cover {
        height: 200px;
        object-fit: cover;
        width: 100%;
        background-color: #f0f0f0;
    }
    .line-clamp-3 {
        display: -webkit-box;
        -webkit-line-clamp: 3;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }
</style>
@endpush

@section('content')

    <div class="content-wrapper">
        <div class="d-block d-lg-flex d-md-flex justify-content-between action-bar">
            <div id="table-actions" class="flex-grow-1 align-items-center">
                @if(in_array('admin', user_roles()))
                <x-forms.link-primary :link="route('research.library.create')"
                    class="mr-3 openRightModal float-left" icon="plus">
                    Add File
                </x-forms.link-primary>
                @endif
            </div>

            <div class="d-flex justify-content-end">
                <div class="btn-group" role="group">
                    <input type="text" id="search-library" class="form-control" placeholder="Search files...">
                </div>
            </div>
        </div>

        <div class="row mt-4" id="library-grid-container">
            @include('research::library.components.files_grid')
        </div>
    </div>

@endsection

@push('scripts')
<script>
    $(document).ready(function() {
        
        // Search
        var timer;
        $('#search-library').on('keyup', function() {
            var value = $(this).val();
            clearTimeout(timer);
            timer = setTimeout(function(){
                loadLibrary(1, value);
            }, 500);
        });

        // Pagination
        $(document).on('click', '.pagination a', function(e) {
            e.preventDefault();
            var page = $(this).attr('href').split('page=')[1];
            loadLibrary(page, $('#search-library').val());
        });

        function loadLibrary(page, search) {
            var url = "{{ route('research.library.index') }}?page=" + page + "&search=" + search;
            $('#library-grid-container').html('<div class="col-12 text-center"><i class="fa fa-spinner fa-spin fa-3x"></i></div>');
            
            $.get(url, function(data) {
                $('#library-grid-container').html(data);
            });
        }
    });
</script>
@endpush
