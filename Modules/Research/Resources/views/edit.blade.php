@extends('layouts.app')

@section('content')

    <div class="content-wrapper">
        <div class="card bg-white border-0 b-shadow-4">
            <x-form id="update-research-data-form" method="PUT">
                <div class="card-header bg-white border-bottom-grey text-capitalize justify-content-between p-20">
                    <div class="row">
                        <div class="col-md-12">
                            <h3 class="heading-h1 mb-3">Edit Research Project</h3>
                        </div>
                    </div>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-6">
                            <x-forms.text fieldId="title" :fieldLabel="__('app.title')" fieldName="title" fieldRequired="true" :fieldValue="$project->title" />
                        </div>
                        <div class="col-md-6">
                            <x-forms.select fieldId="client_id" :fieldLabel="__('app.client')" fieldName="client_id" search="true">
                                <option value="">-- Select Client --</option>
                                @foreach($clients as $client)
                                    <option value="{{ $client->id }}" @if($project->client_id == $client->id) selected @endif>{{ $client->name }}</option>
                                @endforeach
                            </x-forms.select>
                        </div>
                        
                        <div class="col-md-4">
                            <x-forms.datepicker fieldId="start_date" :fieldLabel="__('app.startDate')" fieldName="start_date" :fieldValue="$project->start_date ? $project->start_date->format(company()->date_format) : ''" fieldPlaceholder="Select Date" />
                        </div>
                        <div class="col-md-4">
                            <x-forms.datepicker fieldId="end_date" :fieldLabel="__('app.endDate')" fieldName="end_date" :fieldValue="$project->end_date ? $project->end_date->format(company()->date_format) : ''" fieldPlaceholder="Select Date" />
                        </div>
                        <div class="col-md-4">
                             <x-forms.select fieldId="status" :fieldLabel="__('app.status')" fieldName="status">
                                <option value="ongoing" @if($project->status == 'ongoing') selected @endif>Ongoing</option>
                                <option value="hold" @if($project->status == 'hold') selected @endif>On Hold</option>
                                <option value="completed" @if($project->status == 'completed') selected @endif>Completed</option>
                            </x-forms.select>
                        </div>

                        <div class="col-md-6">
                             <x-forms.textarea fieldId="project_content" fieldLabel="Project Content (Progress Preview)" fieldName="project_content" fieldRequired="true" :fieldValue="$project->project_content" />
                        </div>
                        <div class="col-md-6">
                            <div class="row">
                                <div class="col-md-6">
                                     <x-forms.number fieldId="price" fieldLabel="Price" fieldName="price" :fieldValue="$project->price" />
                                </div>
                                <div class="col-md-6">
                                    <x-forms.select fieldId="payment_status" fieldLabel="Payment Status" fieldName="payment_status">
                                        <option value="unpaid" @if($project->payment_status == 'unpaid') selected @endif>Unpaid</option>
                                        <option value="paid" @if($project->payment_status == 'paid') selected @endif>Paid</option>
                                    </x-forms.select>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="card-footer bg-white border-top-grey p-3">
                    <x-forms.button-primary id="update-research-form" class="mr-3" icon="check">@lang('app.update')</x-forms.button-primary>
                    <x-forms.button-cancel :link="route('research.projects.index')" class="border-0">@lang('app.cancel')</x-forms.button-cancel>
                </div>
            </x-form>
        </div>
    </div>

    @push('scripts')
    <script src="https://cdn.ckeditor.com/ckeditor5/35.4.0/classic/ckeditor.js"></script>
    <script>
        $(document).ready(function() {
            let editorInstance;

            ClassicEditor
                .create(document.querySelector('#project_content'), {
                    toolbar: ['heading', '|', 'bold', 'italic', 'link', 'bulletedList', 'numberedList', '|', 'blockQuote', 'insertTable', '|', 'undo', 'redo'],
                })
                .then(editor => {
                    editorInstance = editor;
                })
                .catch(error => {
                    console.error(error);
                });

            $('#update-research-form').click(function() {
                // Sync Content
                if (editorInstance) {
                    $('#project_content').val(editorInstance.getData());
                }

                const url = "{{ route('research.projects.update', $project->id) }}";
                $.easyAjax({
                    url: url,
                    container: '#update-research-data-form',
                    type: "POST",
                    disableButton: true,
                    buttonSelector: "#update-research-form",
                    data: $('#update-research-data-form').serialize(),
                    success: function(response) {
                        if (response.status == 'success') {
                            window.location.href = response.url;
                        }
                    }
                });
            });
        });
    </script>
    @endpush

@endsection
