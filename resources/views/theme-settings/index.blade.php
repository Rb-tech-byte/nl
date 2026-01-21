@extends('layouts.app')

@push('styles')
    <link rel="stylesheet" href="{{ asset('vendor/css/bootstrap-colorpicker.css') }}"/>
    <style>
         /* Custom minimalist modern tabs */
         .nav-tabs {
             border-bottom: 1px solid #dee2e6;
             margin-bottom: 20px;
         }
         .nav-tabs .nav-link {
             border: none;
             color: #6c757d;
             font-weight: 500;
             padding: 1rem 1.5rem;
             transition: color 0.3s;
             border-bottom: 2px solid transparent;
         }
         .nav-tabs .nav-link:hover {
             color: var(--header_color);
         }
         .nav-tabs .nav-link.active {
             color: var(--header_color);
             border-bottom: 2px solid var(--header_color);
             background: transparent;
         }
         
         .card {
             box-shadow: 0 0 15px rgba(0,0,0,0.05);
             border-radius: 8px;
             border: none;
         }
         
         .settings-btns {
             z-index: 999;
         }
        .form-group label {
            font-weight: 500;
        }

        /* Branding Options Logic */
        .branding-radio {
            position: absolute;
            left: -9999px;
        }
        .branding-option {
            cursor: pointer;
            border: 2px solid #f1f2f3;
            border-radius: 12px;
            padding: 15px;
            text-align: center;
            transition: all 0.3s ease;
            height: 100%;
            background: #fff;
        }
        .branding-option:hover {
            border-color: #d1d2d3;
            transform: translateY(-2px);
        }
        .branding-radio:checked + .branding-option {
            border-color: var(--header_color);
            background-color: #f8faff;
            box-shadow: 0 0 0 1px var(--header_color);
        }
        .branding-img {
            max-width: 100%;
            height: auto;
            margin-bottom: 10px;
            border-radius: 6px;
            border: 1px solid #eee;
        }
        .branding-title {
            font-weight: 600;
            display: block;
            margin-top: 5px;
            color: #333;
        }

        /* File Upload */
        .dropify-wrapper {
            border: 2px dashed #e3e6f0;
            border-radius: 8px;
        }
        .dropify-wrapper:hover {
            border-color: var(--header_color);
        }

        /* Color Picker Inputs */
        .color-picker input {
            border-top-left-radius: 6px;
            border-bottom-left-radius: 6px;
        }
        .input-group-text {
            border-top-right-radius: 6px;
            border-bottom-right-radius: 6px;
        }
    </style>
@endpush

@section('content')

    <div class="content-wrapper">
        <div class="w-100 d-flex text-left">
            @include('sections.setting-sidebar')

            <div class="settings-box bg-additional-grey rounded">
                 <x-form id="editSettings" method="POST" class="ajax-form" enctype="multipart/form-data">
                    <div class="s-b-inner s-b-notifications bg-white b-shadow-4 rounded">
                        <!-- Header -->
                        <div class="s-b-n-header" id="tabs">
                            <h2 class="mb-0 p-20 f-21 font-weight-normal border-bottom-grey">
                                @lang('app.menu.themeSettings')
                            </h2>
                        </div>

                        <!-- Content -->
                        <div class="s-b-n-content">
                            <div class="tab-content" id="nav-tabContent">
                                <div class="tab-pane fade show active" id="nav-theme" role="tabpanel" style="width:100%">
                                    <div class="p-20"> <!-- Padding wrapper -->
                                        
                                        <!-- Tabs -->
                                        <ul class="nav nav-tabs mb-3" id="theme-tabs" role="tablist">
                                            <li class="nav-item">
                                                <a class="nav-link active" id="general-tab" data-toggle="tab" href="#general" role="tab" aria-controls="general" aria-selected="true">@lang('modules.themeSettings.companySettings')</a>
                                            </li>
                                            <li class="nav-item">
                                                <a class="nav-link" id="auth-tab" data-toggle="tab" href="#auth" role="tab" aria-controls="auth" aria-selected="false">@lang('modules.themeSettings.authTheme')</a>
                                            </li>
                                            <li class="nav-item">
                                                <a class="nav-link" id="admin-tab" data-toggle="tab" href="#admin" role="tab" aria-controls="admin" aria-selected="false">@lang('modules.themeSettings.adminPanelTheme')</a>
                                            </li>
                                            <li class="nav-item">
                                                <a class="nav-link" id="employee-tab" data-toggle="tab" href="#employee" role="tab" aria-controls="employee" aria-selected="false">@lang('modules.themeSettings.employeePanelTheme')</a>
                                            </li>
                                            <li class="nav-item">
                                                <a class="nav-link" id="client-tab" data-toggle="tab" href="#client" role="tab" aria-controls="client" aria-selected="false">@lang('modules.themeSettings.clientPanelTheme')</a>
                                            </li>
                                             <li class="nav-item">
                                                <a class="nav-link" id="landing-tab" data-toggle="tab" href="#landing" role="tab" aria-controls="landing" aria-selected="false">@lang('modules.landingPage.landingPageSettings')</a>
                                            </li>
                                        </ul>

                                        <div class="tab-content" id="theme-tabs-content">
                                            <!-- General Tab (Company Settings) -->
                                            <div class="tab-pane fade show active" id="general" role="tabpanel" aria-labelledby="general-tab">
                                                <div class="row">
                                                    <!-- App Name -->
                                                    <div class="col-lg-6 mb-4">
                                                        <x-forms.text class="mr-0 mr-lg-2 mr-md-2" :fieldLabel="__('modules.accountSettings.appName')"
                                                                      :fieldPlaceholder="__('placeholders.company')" fieldRequired="true" fieldName="app_name"
                                                                      fieldId="app_name" :fieldValue="company()->app_name"
                                                                      :popover="__('messages.appNameToolTip')"
                                                        />
                                                    </div>

                                                    <!-- Branding Style Selection (Custom UI) -->
                                                    <div class="col-lg-6 mb-4">
                                                        <label class="f-14 text-dark-grey mb-12 font-weight-bold" data-toggle="popover" data-trigger="hover" data-content="@lang('messages.brandingStyleToolTip')">
                                                            @lang('modules.themeSettings.selectBrandingStyle') <i class="fa fa-question-circle text-lightest"></i>
                                                        </label>
                                                        <div class="row">
                                                            <div class="col-6">
                                                                <label class="w-100">
                                                                    <input type="radio" name="sidebar_logo_style" value="square" class="branding-radio" @if (company()->sidebar_logo_style == 'square') checked @endif>
                                                                    <div class="branding-option">
                                                                        <img src="{{ asset('img/square-logo-header.png') }}" class="branding-img" alt="Square Logo">
                                                                        <span class="branding-title">@lang('modules.invoiceSettings.template') 1 (Square)</span>
                                                                    </div>
                                                                </label>
                                                            </div>
                                                            <div class="col-6">
                                                                <label class="w-100">
                                                                    <input type="radio" name="sidebar_logo_style" value="full" class="branding-radio" @if (company()->sidebar_logo_style == 'full') checked @endif>
                                                                    <div class="branding-option">
                                                                        <img src="{{ asset('img/full-logo-header.png') }}" class="branding-img" alt="Full Logo">
                                                                        <span class="branding-title">@lang('modules.invoiceSettings.template') 2 (Full)</span>
                                                                    </div>
                                                                </label>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <!-- Logos (Grid) -->
                                                    <div class="col-lg-6">
                                                        <x-forms.file allowedFileExtensions="png jpg jpeg svg bmp" class="mr-0 mr-lg-2 mr-md-2"
                                                                      :fieldLabel="__('modules.accountSettings.lightCompanyLogo')"
                                                                      :fieldValue="company()->masked_light_logo_url" fieldName="light_logo"
                                                                      fieldId="light_logo"
                                                                      :popover="__('messages.lightThemeLogoTooltip')"/>
                                                    </div>
                                                    <div class="col-lg-6">
                                                        <x-forms.file allowedFileExtensions="png jpg jpeg svg bmp" class="mr-0 mr-lg-2 mr-md-2"
                                                                      :fieldLabel="__('modules.accountSettings.darkCompanyLogo')"
                                                                      :fieldValue="company()->masked_default_logo"
                                                                      fieldName="logo" fieldId="logo" :popover="__('messages.darkThemeLogoTooltip')"/>
                                                    </div>
                                                    <div class="col-lg-6">
                                                        <x-forms.file allowedFileExtensions="png jpg jpeg svg bmp" class="mr-0 mr-lg-2 mr-md-2"
                                                                      :fieldLabel="__('modules.themeSettings.loginScreenBackground')"
                                                                      :fieldValue="company()->masked_login_background_url" fieldName="login_background"
                                                                      fieldId="login_background"
                                                                      :popover="__('modules.themeSettings.loginBackgroundSize')"
                                                                      :popover="__('messages.fileFormat.ImageFile')"/>
                                                    </div>
                                                    <div class="col-lg-6">
                                                        <x-forms.file allowedFileExtensions="png jpg jpeg svg bmp" class="mr-0 mr-lg-2 mr-md-2"
                                                                      :fieldLabel="__('modules.accountSettings.faviconImage')"
                                                                      :popover="__('modules.themeSettings.faviconSize')"
                                                                      :fieldValue="company()->masked_favicon_url"
                                                                      fieldName="favicon" fieldId="favicon"
                                                                      :popover="__('messages.fileFormat.ImageFile')"/>
                                                    </div>
                                                </div>
                                            </div>

                                            <!-- Auth Tab -->
                                            <div class="tab-pane fade" id="auth" role="tabpanel" aria-labelledby="auth-tab">
                                                <div class="row">
                                                    <div class="col-lg-12 mb-3">
                                                        <h4 class="mb-0">{{__('modules.themeSettings.authTheme')}}</h4>
                                                        <p class="text-muted f-12">Customize the look of your login and signup pages.</p>
                                                    </div>

                                                    <div class="col-lg-6">
                                                        <div class="form-group my-3">
                                                            <x-forms.label fieldId="logo_background_color" fieldRequired="true"
                                                                           :fieldLabel="__('modules.themeSettings.loginLogoBackgroundColor')">
                                                            </x-forms.label>
                                                            <x-forms.input-group class="color-picker">
                                                                <input type="text" class="form-control height-35 f-14"
                                                                       value="{{ company()->logo_background_color }}" id="logo_background_color"
                                                                       placeholder="{{ __('placeholders.colorPicker') }}" name="logo_background_color">
                                                                <x-slot name="append">
                                                                    <span class="input-group-text height-35 colorpicker-input-addon"><i></i></span>
                                                                </x-slot>
                                                            </x-forms.input-group>
                                                        </div>
                                                    </div>
                                                    <div class="col-lg-6">
                                                        <div class="form-group my-3">
                                                            <x-forms.label fieldId="auth_theme_text" :fieldLabel="__('modules.themeSettings.loginLogoTextColor')"
                                                            :popover="__('modules.themeSettings.loginLogoTextColorInfo')">
                                                        </x-forms.label>
                                                        <div class="d-flex">
                                                                <x-forms.radio fieldId="auth_theme_text_dark_4"
                                                                                :fieldLabel="__('modules.themeSettings.dark')"
                                                                                fieldName="auth_theme_text" fieldValue="dark" class="auth_theme_text"
                                                                                :checked="(company()->auth_theme_text == 'dark')">
                                                                </x-forms.radio>
                                                                <x-forms.radio fieldId="auth_theme_text_light_4"
                                                                                :fieldLabel="__('modules.themeSettings.light')"
                                                                                fieldValue="light" fieldName="auth_theme_text" class="auth_theme_text"
                                                                                :checked="(company()->auth_theme_text == 'light')">
                                                                </x-forms.radio>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    
                                                     <div class="col-lg-6">
                                                        <div class="form-group my-3">
                                                            <x-forms.label fieldId="colorselector" fieldRequired="true"
                                                                           :fieldLabel="__('modules.themeSettings.headerColor')">
                                                            </x-forms.label>
                                                            <x-forms.input-group class="color-picker">
                                                                <input type="text" class="form-control height-35 f-14"
                                                                        value="{{ company()->header_color }}"
                                                                        placeholder="{{ __('placeholders.colorPicker') }}" name="global_header_color">
                                                                <x-slot name="append">
                                                                    <span class="input-group-text height-35 colorpicker-input-addon"><i></i></span>
                                                                </x-slot>
                                                            </x-forms.input-group>
                                                        </div>
                                                    </div>
                                                    <div class="col-lg-6">
                                                        <div class="form-group my-3">
                                                            <x-forms.label fieldId="auth_theme" :fieldLabel="__('modules.themeSettings.authTheme')"
                                                                            :popover="__('modules.themeSettings.authThemeInfo')">
                                                            </x-forms.label>
                                                            <div class="d-flex">
                                                                <x-forms.radio fieldId="auth_theme_dark" :fieldLabel="__('modules.themeSettings.dark')"
                                                                                fieldName="auth_theme" fieldValue="dark" class="auth_theme"
                                                                                :checked="(company()->auth_theme == 'dark')">
                                                                </x-forms.radio>
                                                                <x-forms.radio fieldId="auth_theme_light" :fieldLabel="__('modules.themeSettings.light')"
                                                                                fieldValue="light" fieldName="auth_theme" class="auth_theme"
                                                                                :checked="(company()->auth_theme == 'light')">
                                                                </x-forms.radio>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-12 mt-3">
                                                         <x-alert type="info" icon="info-circle">@lang('messages.darkThemeRestrictionInfo')</x-alert>
                                                    </div>
                                                </div>
                                            </div>

                                            <!-- Admin Theme -->
                                            <div class="tab-pane fade" id="admin" role="tabpanel" aria-labelledby="admin-tab">
                                                <div class="row">
                                                    @include('theme-settings.ajax.admin_theme_settings')
                                                </div>
                                            </div>

                                            <!-- Employee Theme -->
                                            <div class="tab-pane fade" id="employee" role="tabpanel" aria-labelledby="employee-tab">
                                                <div class="row">
                                                    @include('theme-settings.ajax.employee_theme_settings')
                                                </div>
                                            </div>

                                            <!-- Client Theme -->
                                            <div class="tab-pane fade" id="client" role="tabpanel" aria-labelledby="client-tab">
                                                <div class="row">
                                                    @include('theme-settings.ajax.client_theme_settings')
                                                </div>
                                            </div>

                                             <!-- Landing Page Tab -->
                                            <div class="tab-pane fade" id="landing" role="tabpanel" aria-labelledby="landing-tab">
                                                <div class="row">
                                                    @include('theme-settings.ajax.landing_page_settings')
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Buttons (Static at bottom) -->
                                        <div class="settings-btns p-3 d-flex justify-content-end border-top mt-4">
                                            <x-forms.button-primary id="save-form" class="mr-3" icon="check">@lang('app.save')</x-forms.button-primary>
                                            <x-forms.button-secondary id="reset-colors" icon="undo">@lang('modules.themeSettings.useDefaultTheme')</x-forms.button-secondary>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                 </x-form>
            </div>
        </div>
    </div>

@endsection

@push('scripts')
    
    @if (!user()->dark_theme)
        <script>
            $('.sidebar_theme .custom-control-input').on('change', function (e) {
                // Live preview of sidebar change if needed, otherwise rely on save
                // For deep rewrite, we trust the save process.
            });
        </script>
    @endif

    <script>
        $('.color-picker').colorpicker();
        
        // Removed image-picker initiation as we use custom radio UI

        // Initialize Rich Text Editor
        $(document).ready(function() {
             if(typeof quillImageLoad === 'function') {
                 // Check if editor exists first
                 if($('#hero_text_editor').length > 0) {
                     quillImageLoad('#hero_text_editor');
                 }
             }
        });

        $('.header_color').on('change', function (e) {
            document.documentElement.style.setProperty('--header_color', e.target.value);
        });

        $('#reset-colors').click(function () {
            // Simplified Reset logic: Reset inputs to default values
            $('.header_color').val('#1d82f5');
            $('.sidebar_theme input[value="dark"]').prop('checked', true);
            $('.auth_theme input[value="light"]').prop('checked', true);
            $('#logo_background_color').val('#FFFFFF');
            
            // TODO: Add visual feedback or toast
            Swal.fire({
                title: "@lang('messages.sweetAlertTitle')",
                text: "@lang('messages.themeChangesReset')",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonText: "@lang('modules.themeSettings.useDefaultTheme')",
                cancelButtonText: "@lang('app.cancel')",
                customClass: {
                    confirmButton: 'btn btn-primary mr-3',
                    cancelButton: 'btn btn-secondary'
                },
                buttonsStyling: false
            }).then((result) => {
                if (result.isConfirmed) {
                    $('#save-form').trigger('click');
                }
            });
        });

        $('#save-form').click(function () {
            // Sync Rich Text
            var editor = document.getElementById('hero_text_editor');
            if(editor && editor.children[0]) {
                 $('#hero_text').val(editor.children[0].innerHTML);
            }

            $.easyAjax({
                url: "{{ route('theme-settings.store') }}",
                container: '#editSettings',
                blockUI: true,
                type: "POST",
                file: true, 
                data: $('#editSettings').serialize()
            })
        });

    </script>
@endpush
