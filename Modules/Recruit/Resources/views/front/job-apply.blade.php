@if ($messageforAdmin != null)
    <!-- Alert to admin Start -->
    <div class="row alert">
        <div class="col-md-12 mb-3">
            <div class="bg-white rounded overflow-auto border-grey">
                <div class="col-md-12 mt-3 pb-4 success-message">
                    <p class="text-dark-grey mb-0 text-justify">{{ $messageforAdmin }}</p>
                </div>
            </div>
        </div>
    </div>
    <!-- Alert to admin End -->
@else
    @extends('recruit::layouts.front')
    <!-- Header Start -->
    <style>
        .required:after {
            content: " *";
            color: #ef4444;
        }

        :root {
            --primary-color: {{ $recruitSetting->primary_color ?? '#2563eb' }};
        }

        body {
            background-color: #f8fafc;
            color: #334155;
            font-family: 'Inter', sans-serif;
        }

        .company-logo-header {
            height: 40px;
            width: auto;
            border-radius: 8px;
        }

        .main-content {
            padding-top: 1.5rem;
            padding-bottom: 2rem;
        }

        .apply-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
            border: 1px solid #f1f5f9;
            overflow: hidden;
            margin-bottom: 1.5rem;
        }

        .banner-header {
            height: 160px;
            background-size: cover;
            background-position: center;
            position: relative;
        }
        
        .banner-overlay {
            background: linear-gradient(to bottom, rgba(0,0,0,0) 0%, rgba(0,0,0,0.6) 100%);
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
        }

        .banner-color {
            height: 160px;
            background-color: {{ $recruitSetting->background_color ?? '#4f46e5' }};
            position: relative;
        }

        .job-header-content {
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            padding: 1.5rem;
            color: white;
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
        }

        .company-logo-large {
            width: 80px;
            height: 80px;
            object-fit: contain;
            background: white;
            border-radius: 10px;
            padding: 0.5rem;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
            margin-right: 1rem;
        }
        
        .job-title {
            font-size: 1.75rem;
            font-weight: 800;
            margin-bottom: 0.25rem;
            text-shadow: 0 2px 4px rgba(0,0,0,0.3);
            line-height: 1.2;
        }

        .job-meta {
            font-size: 0.9rem;
            opacity: 0.95;
            text-shadow: 0 1px 2px rgba(0,0,0,0.3);
        }

        .form-section-title {
            font-size: 1.15rem;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 1.25rem;
            padding-bottom: 0.5rem;
            border-bottom: 2px solid #f1f5f9;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        
        .form-section-title i {
            color: var(--primary-color);
            opacity: 0.9;
            font-size: 16px;
        }

        .form-control {
            border-radius: 8px;
            border: 1px solid #cbd5e1;
            padding: 0.6rem 0.75rem;
            height: auto;
            font-size: 0.95rem;
            transition: all 0.2s;
        }

        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        .bootstrap-select .dropdown-toggle {
            border-radius: 8px;
            border: 1px solid #cbd5e1;
            padding: 0.6rem 0.75rem;
            height: auto;
            background: white;
        }
        
        .custom-file-label {
             border-radius: 8px;
             height: auto;
             padding: 0.6rem 0.75rem;
        }
        .custom-file-label::after {
             height: 100%;
             padding: 0.6rem 0.75rem;
             border-radius: 0 8px 8px 0;
        }

        .btn-primary {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
            border-radius: 8px;
            padding: 0.75rem 2rem;
            font-weight: 600;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
            transition: transform 0.1s;
        }
        
        .btn-primary:hover {
            transform: translateY(-1px);
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
            background-color: var(--primary-color); 
            filter: brightness(110%);
        }

        .btn-secondary {
            border-radius: 8px;
            padding: 0.75rem 2rem;
            font-weight: 600;
        }

    </style>
    @section('content')

        <!-- Content Start -->
        <form id="applyForm" method="POST">
            @csrf
            <input type="hidden" name="job_id" value="{{ $job->id }}">
            <input type="hidden" name="location_id" value="{{ $location ? $location->id : ($job->address->first()->id ?? null) }}">
            <input type="hidden" name="companyHash" value="{{ $company->hash }}">
            
            <section class="main-content">
                <div class="container">
                    
                    <!-- Job Header Card -->
                    <div class="apply-card">
                        <div class="@if($recruitSetting->type == 'bg-image') banner-header @else banner-color @endif"
                             @if($recruitSetting->type == 'bg-image') style="background-image: url({{ $recruitSetting->getBgImageUrlAttribute() }})" @endif
                             id="bannerImg">
                             
                             <div class="banner-overlay"></div>
                             
                             <div class="job-header-content">
                                 <div class="d-flex align-items-end">
                                     <div class="d-none d-md-block">
                                        <img src="{{ $recruitSetting->getLogoUrlAttribute() }}" class="company-logo-large" />
                                     </div>
                                     <div class="mb-1">
                                         <h1 class="job-title">{{ $job->title }}</h1>
                                         <div class="job-meta">
                                             @if($location)
                                                 <i class="fa fa-map-marker-alt mr-1"></i> {{ $location->location }} &bull; {{ $location->address }}
                                             @else
                                                 <i class="fa fa-map-marker-alt mr-1"></i> @lang('recruit::modules.front.remoteJob')
                                             @endif
                                             <span class="mx-2">|</span>
                                             <i class="fa fa-clock mr-1"></i> Posted {{ $job->start_date->diffForHumans() }}
                                         </div>
                                     </div>
                                 </div>
                             </div>
                        </div>
                    </div>

                    <!-- Application Form Card -->
                    <div class="apply-card p-4 p-md-5">
                        <div class="row">
                            <div class="col-md-12">
                                <div class="form-section-title">
                                    <i class="fa fa-user-circle"></i> @lang('recruit::modules.front.personalInformation')
                                </div>
                                
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group mb-4">
                                            <x-forms.text fieldId="full_name"
                                                        :fieldLabel="__('recruit::modules.front.fullName')"
                                                        fieldName="full_name"
                                                        fieldRequired="true" :fieldPlaceholder="__('placeholders.name')">
                                            </x-forms.text>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group mb-4">
                                            <x-forms.text fieldId="email" :fieldLabel="__('recruit::modules.front.email')"
                                                        fieldName="email" fieldRequired="true" :fieldPlaceholder="__('placeholders.email')">
                                            </x-forms.text>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group mb-4">
                                            <x-forms.tel fieldId="phone" fieldRequired="true" :fieldLabel="__('app.mobile')"
                                                        fieldName="phone" fieldPlaceholder="e.g. 987654321"></x-forms.tel>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="form-group mb-4">
                                            <x-forms.label class="mb-2" fieldId="selectEmployeeData"
                                                        :fieldLabel="__('recruit::modules.front.yourSkills')">
                                            </x-forms.label>
                                            <x-forms.input-group>
                                                <select class="form-control multiple-users" multiple name="skill_id[]"
                                                        id="selectEmployeeData"
                                                        data-live-search="true" data-size="8">
                                                    @forelse ($skills as $skill)
                                                        <option
                                                            data-content="<span class='badge badge-pill badge-light border'><div class='d-inline-block mr-1'></div> {{ ($skill->skill->name) }}</span>"
                                                            value="{{ $skill->skill->id }}">{{ $skill->skill->name }}</option>
                                                    @empty
                                                        <option value=""> @lang('recruit::messages.noSkillAdded')</option>
                                                    @endforelse
                                                </select>
                                            </x-forms.input-group>
                                        </div>
                                    </div>

                                    @if($job->is_dob_require)
                                        <div class="col-md-4">
                                            <div class="form-group mb-4">
                                                <x-forms.text class="date-picker" :fieldRequired="true"
                                                            :fieldLabel="__('recruit::modules.jobApplication.dateOfBirth')"
                                                            fieldName="date_of_birth"
                                                            fieldId="date_of_birth"
                                                            :fieldPlaceholder="__('placeholders.date')" fieldValue=""/>
                                            </div>
                                        </div>
                                    @endif
                                    @if($job->is_gender_require)
                                        <div class="col-md-4">
                                            <div class="form-group mb-4">
                                                <x-forms.select fieldId="gender" fieldRequired="true"
                                                                :fieldLabel="__('recruit::modules.jobApplication.gender')"
                                                                fieldName="gender">
                                                    <option value="">--</option>
                                                    <option value="male">@lang('app.male')</option>
                                                    <option value="female">@lang('app.female')</option>
                                                    <option value="others">@lang('app.others')</option>
                                                </x-forms.select>
                                            </div>
                                        </div>
                                    @endif

                                    <div class="col-md-4">
                                        <div class="form-group mb-4">
                                            <x-forms.select fieldId="total_experience"
                                                            :fieldLabel="__('recruit::modules.jobApplication.experience')"
                                                            fieldName="total_experience">
                                                <option value="">--</option>
                                                <option
                                                    value="fresher">@lang('recruit::modules.jobApplication.fresher')</option>
                                                <option value="1-2">1-2 @lang('recruit::modules.jobApplication.years')</option>
                                                <option value="3-4">3-4 @lang('recruit::modules.jobApplication.years')</option>
                                                <option value="5-6">5-6 @lang('recruit::modules.jobApplication.years')</option>
                                                <option value="7-8">7-8 @lang('recruit::modules.jobApplication.years')</option>
                                                <option value="9-10">
                                                    9-10 @lang('recruit::modules.jobApplication.years')</option>
                                                <option value="11-12">
                                                    11-12 @lang('recruit::modules.jobApplication.years')</option>
                                                <option value="13-14">
                                                    13-14 @lang('recruit::modules.jobApplication.years')</option>
                                                <option value="over-15">@lang('recruit::modules.jobApplication.over15')</option>
                                            </x-forms.select>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="form-group mb-4">
                                            <x-forms.text fieldId="current_location"
                                                        :fieldLabel="__('recruit::modules.jobApplication.currentLocation')"
                                                        fieldName="current_location"
                                                        :fieldPlaceholder="__('recruit::modules.jobApplication.currentLocationPlaceholder')">
                                            </x-forms.text>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group mb-4">
                                            <x-forms.label class="mb-2" fieldId="current_ctc"
                                                        :fieldLabel="(__('recruit::modules.jobApplication.currentSalary') == 'recruit::modules.jobApplication.currentSalary' ? 'Current Salary' : __('recruit::modules.jobApplication.currentSalary')) . ' (' . $job->currency->currency_symbol . ')'">
                                            </x-forms.label>
                                            <x-forms.input-group>
                                                <input type="number" min="0" class="form-control height-35 f-14"
                                                    name="current_ctc"
                                                    placeholder="@lang('recruit::modules.jobApplication.currentCtcPlaceHolder')">
                                            </x-forms.input-group>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="form-group mb-4">
                                            <x-forms.select fieldId="notice_period"
                                                            :fieldLabel="__('recruit::modules.jobApplication.noticePeriod')"
                                                            fieldName="notice_period">
                                                <option value="">--</option>
                                                <option value="15">15 @lang('recruit::modules.jobApplication.days')</option>
                                                <option value="30">30 @lang('recruit::modules.jobApplication.days')</option>
                                                <option value="45">45 @lang('recruit::modules.jobApplication.days')</option>
                                                <option value="60">60 @lang('recruit::modules.jobApplication.days')</option>
                                                <option value="75">75 @lang('recruit::modules.jobApplication.days')</option>
                                                <option value="90">90 @lang('recruit::modules.jobApplication.days')</option>
                                                <option value="over-90">@lang('recruit::modules.jobApplication.over90')</option>
                                            </x-forms.select>
                                        </div>
                                    </div>

                                    <div class="col-md-4">
                                        <div class="form-group mb-4">
                                            <x-forms.select fieldId="source" fieldName="source"
                                                            :fieldLabel="__('recruit::modules.front.source')">
                                                <option value="">--</option>
                                                @foreach ($applicationSources as $source)
                                                    <option
                                                        value="{{$source->id}}"> {{ ($source->application_source) }}</option>
                                                @endforeach
                                            </x-forms.select>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    @if($job->is_resume_require)
                                        <div class="col-md-6">
                                            <div class="form-group mb-4">
                                                <x-forms.label class="mb-2" fieldRequired="true" fieldId="resume"
                                                            :fieldLabel="__('recruit::modules.front.resume')"
                                                ></x-forms.label>
                                                <div class="custom-file">
                                                    <input type="file" class="custom-file-input" name="resume"
                                                        accept="txt pdf doc xls xlsx docx rtf png jpg jpeg svg">
                                                    <label class="custom-file-label text-truncate" for="resume">@lang('recruit::app.menu.add') @lang('recruit::app.jobApplication.resume')</label>
                                                </div>
                                            </div>
                                        </div>
                                    @endif
                                    @if($job->is_photo_require)
                                        <div class="col-md-6">
                                            <div class="form-group mb-4">
                                                <x-forms.label class="mb-2" fieldRequired="true" fieldId="photo"
                                                            :fieldLabel="__('recruit::modules.front.photo')"
                                                ></x-forms.label>
                                                <div class="custom-file">
                                                    <input type="file" class="custom-file-input" name="photo"
                                                        accept="image/jpeg, image/jpg, image/png">
                                                    <label class="custom-file-label text-truncate" for="photo">@lang('recruit::app.menu.add') @lang('recruit::modules.front.photo')</label>
                                                </div>
                                            </div>
                                        </div>
                                    @endif
                                </div>
                                <div class="col-md-12 mt-4 px-0">
                                    <div class="form-group mb-4">
                                        <x-forms.textarea class="mr-0 mr-lg-2 mr-md-2"
                                                        :fieldLabel="__('recruit::modules.jobApplication.coverLetter')"
                                                        fieldName="cover_letter"
                                                        fieldId="cover_letter"
                                                        :fieldPlaceholder="__('recruit::modules.jobApplication.coverLetter')">
                                        </x-forms.textarea>
                                    </div>
                                    
                                    <div class="form-group mb-4">
                                        <x-forms.label class="mb-2" fieldId="cover_letter_file"
                                                    :fieldLabel="__('recruit::modules.jobApplication.coverLetter') . ' (' . __('app.file') . ')'"
                                        ></x-forms.label>
                                        <div class="custom-file">
                                            <input type="file" class="custom-file-input" name="cover_letter_file"
                                                accept="txt pdf doc xls xlsx docx rtf">
                                            <label class="custom-file-label text-truncate" for="cover_letter_file">@lang('recruit::app.menu.add') @lang('recruit::modules.jobApplication.coverLetter')</label>
                                        </div>
                                    </div>
                                </div>

                                @if(count($fields) > 0)
                                    <div class="form-section-title mt-5">
                                        <i class="fa fa-list-alt"></i> @lang('recruit::modules.front.additionalDetails')
                                    </div>

                                    <div class="p-20">
                                        <x-recruit::cards.custom-question-field :fields="$fields"/>
                                    </div>

                                @endif

                                @if(!is_null($recruitSetting->legal_term))
                                    <div class="form-section-title mt-5">
                                        <i class="fa fa-gavel"></i> @lang('recruit::modules.front.termsCondition')
                                    </div>
                                    <div class="col-md-12 p-0 mb-4">
                                        <div class="bg-light p-3 rounded text-justify text-dark-grey border">
                                            {!! $recruitSetting->legal_term !!}
                                        </div>
                                    </div>
                                    <div class="col-md-12 p-0">
                                        <x-forms.checkbox :fieldLabel="__('recruit::modules.front.agreeCondition')"
                                                        fieldName="term_agreement" fieldId="term_agreement"/>
                                    </div>
                                @else
                                    <input type="hidden" name="term_agreement" id="term_agreement" value="off"/>
                                @endif

                                @if ($recruitSetting->google_recaptcha_status == 'active')
                                    @if($globalSetting->google_recaptcha_status == 'active' && $globalSetting->google_recaptcha_v2_status == 'active')
                                        <div class="col-md-12 col-lg-12 mt-2 mb-2" id="captcha_container"></div>
                                    @endif

                                    {{-- This is used for google captcha v3 --}}
                                    <input type="hidden" id="g_recaptcha" name="g_recaptcha">

                                    @if ($errors->has('g-recaptcha-response'))
                                        <div class="help-block with-errors text-danger">{{ $errors->first('g-recaptcha-response') }}</div>
                                    @endif
                                @endif

                                <div class="col-md-12 mt-5">
                                    <div class='d-flex justify-content-start align-items-center gap-3'>
                                        <button type="button" id="save-form" class="btn btn-primary mr-3">
                                            <i class="fa fa-check mr-2"></i> @lang('recruit::modules.front.apply')
                                        </button>
                                        <a href="{{ route('job_opening', $company->hash) }}" class="btn btn-secondary text-dark text-decoration-none">
                                            @lang('app.cancel')
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </form>
    @endsection
    <!-- Content End -->
    @push('scripts')

        <script>

            if ($('.custom-date-picker').length > 0) {
                datepicker('.custom-date-picker', {
                    position: 'bl',
                    ...datepickerConfig
                });
            }

            function checkboxChange(parentClass, id) {
                var checkedData = '';
                $('.' + parentClass).find("input[type= 'checkbox']:checked").each(function() {
                    checkedData = (checkedData !== '') ? checkedData + ', ' + $(this).val() : $(this).val();
                });
                $('#' + id).val(checkedData);
            }

            $("#selectEmployeeData").selectpicker({
                actionsBox: true,
                selectAllText: "{{ __('modules.permission.selectAll') }}",
                deselectAllText: "{{ __('modules.permission.deselectAll') }}",
                multipleSeparator: " ",
                selectedTextFormat: "count > 8",
                countSelectedText: function (selected, total) {
                    return selected + " {{ __('app.membersSelected') }} ";
                }
            });

            $(".custom-file-input").on("change", function () {
                var fileName = $(this).val().split("\\").pop();
                $(this).siblings(".custom-file-label").addClass("selected").html(fileName);
            });

            $('body').on('click', '#save-form', function () {

                $.easyAjax({
                    url: "{{ route('save_application') }}",
                    container: '#applyForm',
                    type: "POST",
                    disableButton: true,
                    blockUI: true,
                    file: true,
                    redirect: true,
                    data: $('#applyForm').serialize(),
                    success: function (response) {
                        if (response.status == "success") {
                            window.location.href = response.redirectUrl;
                        }
                    }
                });
            });

            @if($job->is_dob_require)
                datepicker('#date_of_birth', {
                    position: 'bl',
                    maxDate: new Date(),

                    ...datepickerConfig
                });
            @endif

            @if(count($fields) > 0)
                datepicker('#answer', {
                    position: 'bl',

                    ...datepickerConfig
                });
            @endif

        </script>

        @if($recruitSetting->google_recaptcha_status == 'active')
            @if($globalSetting->google_recaptcha_status == 'active' && $globalSetting->google_recaptcha_v2_status == 'active')
            <script src="https://www.google.com/recaptcha/api.js?onload=onloadCallback&render=explicit"
                    async defer></script>
            <script>
                var gcv3;
                var onloadCallback = function () {
                    // Renders the HTML element with id 'captcha_container' as a reCAPTCHA widget.
                    // The id of the reCAPTCHA widget is assigned to 'gcv3'.
                    gcv3 = grecaptcha.render('captcha_container', {
                        'sitekey': '{{$globalSetting->google_recaptcha_v2_site_key}}',
                        'theme': 'light',
                        'callback': function (response) {
                            if (response) {
                                $('#g_recaptcha').val(response);
                            }
                        },
                    });
                };
            </script>
            @endif

            @if($globalSetting->google_recaptcha_status == 'active' && $globalSetting->google_recaptcha_v3_status == 'active')
                <script
                    src="https://www.google.com/recaptcha/api.js?render={{$globalSetting->google_recaptcha_v3_site_key}}"></script>
                <script>
                    grecaptcha.ready(function () {
                        grecaptcha.execute('{{$globalSetting->google_recaptcha_v3_site_key}}').then(function (token) {
                            // Add your logic to submit to your backend server here.
                            $('#g_recaptcha').val(token);
                        });
                    });
                </script>
            @endif
        @endif
    @endpush
@endif
