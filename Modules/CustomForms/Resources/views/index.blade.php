@extends('layouts.app')

@push('datatable-styles')
    @include('sections.datatable_css')
@endpush

@section('filter-section')
    <div class="d-flex d-lg-block py-3">
        <div class="d-flex align-items-center">
            <h3 class="heading-h3 mb-0 font-weight-bold">@lang('Custom Forms')</h3>
        </div>
    </div>
@endsection

@section('content')
    <div class="content-wrapper">
        <div class="d-block d-lg-flex d-md-flex justify-content-between action-bar mb-3">
            <div id="table-actions" class="flex-grow-1 align-items-center">
                <x-forms.link-primary :link="route('customforms.create')" class="mr-3 float-left" icon="plus">
                    Create New Form
                </x-forms.link-primary>
            </div>
        </div>

        <div class="d-flex flex-column w-tables rounded mt-3 bg-white w-100">
            @if($forms->isEmpty())
                <x-cards.no-record icon="list" :message="'No forms created yet.'" />
            @else
                <div class="table-responsive">
                    <table class="table table-hover border-0 w-100">
                        <thead>
                            <tr>
                                <th>Title</th>
                                <th>Target Module</th>
                                <th>Status</th>
                                <th>Public Link</th>
                                <th class="text-right">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach($forms as $form)
                                <tr>
                                    <td>
                                        <a href="{{ route('customforms.submissions', $form->id) }}" class="text-dark-grey f-w-500">
                                            {{ $form->title }}
                                        </a>
                                        <br>
                                        <small class="text-lightest">{{ $form->description }}</small>
                                    </td>
                                    <td>
                                        <span class="badge badge-secondary">{{ ucfirst($form->target_module ?? 'Generic') }}</span>
                                    </td>
                                    <td>
                                        @if($form->status == 'active')
                                            <i class="fa fa-circle mr-1 text-light-green f-10"></i> Active
                                        @else
                                            <i class="fa fa-circle mr-1 text-red f-10"></i> Inactive
                                        @endif
                                    </td>
                                    <td>
                                        @if($form->public_token)
                                            <!-- Hidden input for clipboard -->
                                            <input type="text" class="d-none" value="{{ route('customforms.public.show', $form->public_token) }}" id="copy-{{ $form->id }}">
                                            
                                            <div class="d-flex align-items-center">
                                                <button class="btn btn-sm btn-secondary btn-circle copy-link mr-2" data-toggle="tooltip" data-original-title="Copy Link" data-clipboard-target="#copy-{{ $form->id }}">
                                                    <i class="fa fa-copy"></i>
                                                </button>
                                                <a href="{{ route('customforms.public.show', $form->public_token) }}" target="_blank" class="btn btn-sm btn-secondary btn-circle" data-toggle="tooltip" data-original-title="Open Form">
                                                    <i class="fa fa-external-link-alt"></i>
                                                </a>
                                            </div>
                                        @else
                                            -
                                        @endif
                                    </td>
                                    <td class="text-right">
                                        <div class="task_view">
                                            <div class="dropdown">
                                                <a class="task_view_more d-flex align-items-center justify-content-center dropdown-toggle" type="link"
                                                    id="dropdownMenuLink-{{ $form->id }}" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" data-boundary="viewport">
                                                    <i class="icon-options-vertical icons"></i>
                                                </a>
                                                <div class="dropdown-menu dropdown-menu-right" aria-labelledby="dropdownMenuLink-{{ $form->id }}">
                                                    <a href="{{ route('customforms.submissions', $form->id) }}" class="dropdown-item">
                                                        <i class="fa fa-list mr-2"></i> View Submissions
                                                    </a>
                                                    <a href="{{ route('customforms.edit', $form->id) }}" class="dropdown-item">
                                                        <i class="fa fa-edit mr-2"></i> Edit
                                                    </a>
                                                    <a href="javascript:;" class="dropdown-item delete-form" data-form-id="{{ $form->id }}">
                                                        <i class="fa fa-trash mr-2"></i> Delete
                                                    </a>
                                                </div>
                                            </div>
                                        </div>
                                        <form action="{{ route('customforms.destroy', $form->id) }}" method="POST" id="delete-form-{{ $form->id }}" class="d-none">
                                            @csrf
                                            @method('DELETE')
                                        </form>
                                    </td>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>
            @endif
        </div>
    </div>
@endsection

@push('scripts')
    <script src="{{ asset('vendor/jquery/clipboard.min.js') }}"></script>
    <script>
        $(document).ready(function() {
            var clipboard = new ClipboardJS('.copy-link');

            clipboard.on('success', function(e) {
                Swal.fire({
                    icon: 'success',
                    text: 'Link Copied!',
                    toast: true,
                    position: 'top-end',
                    timer: 3000,
                    timerProgressBar: true,
                    showConfirmButton: false
                });
            });

            $('body').on('click', '.delete-form', function() {
                var id = $(this).data('form-id');
                Swal.fire({
                    title: "Are you sure?",
                    text: "You will not be able to recover this form!",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Yes, delete it!'
                }).then((result) => {
                    if (result.isConfirmed) {
                        $('#delete-form-'+id).submit();
                    }
                })
            });
            
            $("body").tooltip({
                selector: '[data-toggle="tooltip"]'
            });
        });
    </script>
@endpush
