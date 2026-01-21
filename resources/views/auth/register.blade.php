<x-auth>
    <form id="login-form" action="{{ route('login') }}" class="ajax-form" method="POST">
        {{ csrf_field() }}
        
        <!-- Logo/Icon -->
        <div class="auth-icon">
            @if($globalSetting->logo_url)
                <img src="{{ $globalSetting->logo_url }}" alt="Logo">
            @else
                <i class="fas fa-user-plus"></i>
            @endif
        </div>

        <!-- Heading -->
        <h3>Create Account</h3>
        <p class="auth-subtitle">Join us today and get started</p>

        @if ($errors->any())
            <div class="alert alert-danger">
                <ul class="mb-0 pl-3">
                    @foreach ($errors->all() as $error)
                        <li>{{ $error }}</li>
                    @endforeach
                </ul>
            </div>
        @endif

        <!-- Full Name -->
        <div class="form-group">
            <label for="name">
                <i class="fas fa-user"></i>
                @lang('app.name')
                <sup class="text-danger">*</sup>
            </label>
            <div class="input-with-icon">
                <i class="fas fa-user-circle"></i>
                <input type="text" tabindex="1" name="name"
                       class="form-control"
                       placeholder="Enter your full name" id="name" autofocus>
            </div>
        </div>

        <!-- Email Address -->
        <div class="form-group">
            <label for="email">
                <i class="fas fa-envelope"></i>
                @lang('auth.email')
                <sup class="text-danger">*</sup>
            </label>
            <div class="input-with-icon">
                <i class="fas fa-at"></i>
                <input tabindex="2" type="email" name="email"
                       class="form-control"
                       placeholder="your.email@example.com" id="email">
            </div>
            <input type="hidden" id="g_recaptcha" name="g_recaptcha">
        </div>

        <!-- Password -->
        <div class="form-group">
            <label for="password">
                <i class="fas fa-lock"></i>
                @lang('app.password')
                <sup class="text-danger">*</sup>
            </label>
            <div class="input-group">
                <div class="input-with-icon w-100">
                    <i class="fas fa-key"></i>
                    <input type="password" name="password" id="password"
                           placeholder="Create a strong password" tabindex="3"
                           class="form-control">
                    <button type="button" tabindex="4" data-toggle="tooltip"
                            data-original-title="@lang('app.viewPassword')"
                            class="toggle-password">
                        <i class="fa fa-eye"></i>
                    </button>
                </div>
            </div>
        </div>

        <!-- Company Name (Optional) -->
        <div class="form-group">
            <label for="company_name">
                <i class="fas fa-building"></i>
                @lang('modules.client.companyName')
                <span class="text-muted">(Optional)</span>
            </label>
            <div class="input-with-icon">
                <i class="fas fa-briefcase"></i>
                <input type="text" tabindex="5" name="company_name"
                       class="form-control"
                       placeholder="e.g., University of Dar es Salaam" id="company_name">
            </div>
        </div>

        @if ($globalSetting->google_recaptcha_status == 'active' && $globalSetting->google_recaptcha_v2_status == 'active')
            <div class="form-group" id="captcha_container"></div>
        @endif

        @if ($errors->has('g-recaptcha-response'))
            <div class="invalid-feedback d-block">{{ $errors->first('g-recaptcha-response') }}</div>
        @endif

        <!-- Terms and Conditions -->
        @if ($globalSetting->sign_up_terms == 'yes')
            <div class="custom-checkbox mb-3">
                <input autocomplete="off" id="read_agreement"
                    name="terms_and_conditions" type="checkbox">
                <label for="read_agreement">
                    I accept the <a href="{{ $globalSetting->terms_link }}" target="_blank" id="terms_link" class="auth-link">Terms and Conditions</a>
                </label>
            </div>
        @endif

        <!-- Register Button -->
        <button type="button" id="submit-register" class="btn-auth btn-primary-auth">
            @lang('app.signUp')
            <i class="fas fa-arrow-right"></i>
        </button>

        <!-- Login Link -->
        <div class="auth-footer">
            Already have an account?
            <a href="{{ route('login') }}" class="auth-link">Sign in</a>
        </div>

        <!-- Info Text -->
        <div class="info-text">
            <i class="fas fa-info-circle"></i>
            <span>Enter your Tanzania mobile number for SMS notifications about orders and services</span>
        </div>

        <input type="hidden" name="locale" value="{{ session()->has('locale') ? session('locale') : global_setting()->locale }}">
    </form>

    <x-slot name="scripts">
        @if ($globalSetting->google_recaptcha_status == 'active' && $globalSetting->google_recaptcha_v2_status == 'active')
            <script src="https://www.google.com/recaptcha/api.js?onload=onloadCallback&render=explicit" async
                    defer></script>
            <script>
                var gcv3;
                var onloadCallback = function () {
                    gcv3 = grecaptcha.render('captcha_container', {
                        'sitekey': '{{ $globalSetting->google_recaptcha_v2_site_key }}',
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
        @if ($globalSetting->google_recaptcha_status == 'active' && $globalSetting->google_recaptcha_v3_status == 'active')
            <script
                src="https://www.google.com/recaptcha/api.js?render={{ $globalSetting->google_recaptcha_v3_site_key }}"></script>
            <script>
                grecaptcha.ready(function () {
                    grecaptcha.execute('{{ $globalSetting->google_recaptcha_v3_site_key }}').then(function (token) {
                        $('#g_recaptcha').val(token);
                    });
                });
            </script>
        @endif

        <script>
            $(document).ready(function () {

                $('#submit-register').click(function () {

                    const url = "{{ route('register') }}";

                    $.easyAjax({
                        url: url,
                        container: '.auth-card',
                        disableButton: true,
                        buttonSelector: "#submit-register",
                        type: "POST",
                        blockUI: true,
                        data: $('#login-form').serialize(),
                        success: function (response) {
                            window.location.href = "{{ route('dashboard') }}";
                        }
                    })
                });

                @if (session('message'))
                Swal.fire({
                    icon: 'error',
                    text: '{{ session('message') }}',
                    showConfirmButton: true,
                    customClass: {
                        confirmButton: 'btn btn-primary',
                    },
                    showClass: {
                        popup: 'swal2-noanimation',
                        backdrop: 'swal2-noanimation'
                    },
                })
                @endif

            });
        </script>
    </x-slot>

</x-auth>
