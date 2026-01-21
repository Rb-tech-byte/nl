@extends('layouts.app')

@push('datatable-styles')
    @include('sections.datatable_css')
@endpush

@section('filter-section')
    <div class="d-flex d-lg-block py-3">
        <div class="d-flex align-items-center">
             <x-forms.link-secondary :link="route('customforms.index')" class="mr-3" icon="arrow-left">
                @lang('app.back')
             </x-forms.link-secondary>
            <h3 class="heading-h3 mb-0 font-weight-bold">Submissions: {{ $form->title }}</h3>
        </div>
    </div>
@endsection

@section('content')
    <div class="content-wrapper">
        <div class="d-block d-lg-flex d-md-flex justify-content-between action-bar mb-3">
            <div id="table-actions" class="flex-grow-1 align-items-center">
                {{-- Buttons injected by DataTable --}}
            </div>
        </div>

        <div class="d-flex flex-column w-tables rounded mt-3 bg-white w-100">
             {!! $dataTable->table(['class' => 'table table-hover border-0 w-100']) !!}
        </div>
    </div>

    {{-- Detail Modal --}}
    <div class="modal fade" id="submissionDetailModal" tabindex="-1" role="dialog" aria-labelledby="modelTitleId" aria-hidden="true">
        <div class="modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Submission Details</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                </div>
                <div class="modal-body" style="background-color: #f3f4f6;">
                    <button class="btn btn-secondary btn-sm mb-3 no-print" onclick="printModal()">
                        <i class="fa fa-print"></i> Print
                    </button>
                    <div id="printable-area" class="bg-white p-4 shadow-sm rounded">
                        <h4 class="mb-4 border-bottom pb-2">{{ $form->title }}</h4>
                        <div id="submission-detail-body">
                            {{-- Filled by JS --}}
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>
@endsection

@push('scripts')
    @include('sections.datatable_js')
    
    <script>
        const fieldMap = {!! json_encode($form->fields->pluck('label', 'name')->toArray()) !!};

        function printModal() {
            var printContents = document.getElementById('printable-area').innerHTML;
            var originalContents = document.body.innerHTML;

            document.body.innerHTML = printContents;

            window.print();

            document.body.innerHTML = originalContents;
            // Reload to restore event listeners destroyed by replacing body
            window.location.reload(); 
        }

        $(document).ready(function() {
            $('body').on('click', '.delete-table-row', function() {
                var id = $(this).data('submission-id');
                Swal.fire({
                    title: "@lang('messages.sweetAlertTitle')",
                    text: "You will not be able to recover this submission!",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Yes, delete it!'
                }).then((result) => {
                    if (result.isConfirmed) {
                        var url = "{{ route('customforms.delete-submission', ':id') }}";
                        url = url.replace(':id', id);
                        var token = "{{ csrf_token() }}";

                        $.easyAjax({
                            type: 'POST',
                            url: url,
                            data: {'_token': token, '_method': 'DELETE'},
                            success: function (response) {
                                if (response.status == "success") {
                                    window.LaravelDataTables["submissions-table"].draw();
                                }
                            }
                        });
                    }
                })
            });

            $('body').on('click', '.view-submission', function() {
                var data = $(this).data('submission-data');
                var html = '';
                
                $.each(data, function(key, value) {
                     var label = fieldMap[key] || key;
                     
                     // Form group style
                     html += `
                        <div class="form-group mb-3 border-bottom pb-2">
                             <label class="font-weight-bold text-dark-grey">${label}</label>
                             <div class="f-15">${Array.isArray(value) ? value.join(', ') : value}</div>
                        </div>
                     `;
                });

                $('#submission-detail-body').html(html);
                $('#submissionDetailModal').modal('show');
            });
        });
    </script>
@endpush
