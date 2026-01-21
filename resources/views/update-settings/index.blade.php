@extends('layouts.app')

@section('content')

    <!-- SETTINGS START -->
    <div class="w-100 d-flex ">

        <x-setting-sidebar :activeMenu="$activeSettingMenu"></x-setting-sidebar>

        <x-setting-card>
            <x-slot name="header">
                <div class="s-b-n-header" id="tabs">
                    <h2 class="mb-0 p-20 f-21 font-weight-normal text-capitalize border-bottom-grey">
                        @lang($pageTitle)
                    </h2>
                </div>
            </x-slot>

            <div class="col-lg-12 col-md-12 w-100 p-4 ">
               
               <div class="card bg-white border-0 b-shadow-4 mb-4">
                   <div class="card-header bg-white border-bottom-grey text-capitalize justify-content-between p-20">
                       <h4 class="f-18 f-w-500 mb-0">NL System Details</h4>
                   </div>
                   <div class="card-body">
                        <div class="row">
                            <div class="col-md-3">
                                <h6 class="text-muted f-12 mb-1">App Version</h6>
                                <p class="f-15 f-w-500">{{ $appVersion }}</p>
                            </div>
                            <div class="col-md-3">
                                <h6 class="text-muted f-12 mb-1">Laravel Version</h6>
                                <p class="f-15 f-w-500">{{ app()->version() }}</p>
                            </div>
                            <div class="col-md-3">
                                <h6 class="text-muted f-12 mb-1">PHP Version</h6>
                                <p class="f-15 f-w-500">{{ phpversion() }}</p>
                            </div>
                             <div class="col-md-3">
                                <h6 class="text-muted f-12 mb-1">Database</h6>
                                <p class="f-15 f-w-500">{{ $databaseType }} ({{ $mysql_version }})</p>
                            </div>
                        </div>
                   </div>
               </div>

               <div class="card bg-white border-0 b-shadow-4">
                   <div class="card-header bg-white border-bottom-grey text-capitalize justify-content-between p-20">
                       <h4 class="f-18 f-w-500 mb-0">Local Update</h4>
                   </div>
                   <div class="card-body">
                        <x-form id="update-form" method="POST" class="form-horizontal">
                            <div class="row">
                                <div class="col-md-12">
                                    <x-forms.file allowedFileExtensions="zip" name="file" label="Upload Update File (.zip)" fieldLabel="" fieldName="file" fieldId="file" />
                                </div>
                                <div class="col-md-12 mt-3">
                                    <x-forms.button-primary id="submit-update" icon="cloud-upload">Upload & Install</x-forms.button-primary>
                                </div>
                            </div>
                        </x-form>
                   </div>
               </div>

            </div>

        </x-setting-card>

    </div>
    <!-- SETTINGS END -->
@endsection

@push('scripts')
    <script>
        $('body').on('click', '#submit-update', function() {
            $.easyAjax({
                url: "{{ route('update-settings.store') }}",
                container: '#update-form',
                type: "POST",
                file: true,
                success: function(response) {
                    if(response.status == 'success' && response.data && response.data.filePath) {
                        installUpdate(response.data.filePath);
                    } else if (response.status == 'success' && response.filePath) {
                         // Fallback if data wrapper is missing
                         installUpdate(response.filePath);
                    }
                }
            })
        });

        function installUpdate(filePath) {
             Swal.fire({
                title: "Install Update?",
                text: "The file has been uploaded. Do you want to install it now? This will overwrite files.",
                icon: "warning",
                showCancelButton: true,
                confirmButtonColor: "#3085d6",
                cancelButtonColor: "#d33",
                confirmButtonText: "Yes, Install"
            }).then((result) => {
                if (result.isConfirmed) {
                    $.easyAjax({
                        url: "{{ route('update-settings.install') }}",
                        type: "GET",
                        data: { filePath: filePath },
                        success: function(response) {
                            if(response.status == 'success') {
                                window.location.reload();
                            }
                        }
                    });
                }
            });
        }
    </script>
@endpush
