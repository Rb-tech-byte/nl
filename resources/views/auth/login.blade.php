<x-auth>
    <form id="login-form" action="{{ route('login') }}" class="ajax-form" method="POST">
        {{ csrf_field() }}
        
        <!-- Logo/Icon -->
        <div class="auth-icon">
            @if($globalSetting->logo_url)
                <img src="{{ $globalSetting->logo_url }}" alt="Logo">
            @else
                <i class="fas fa-shield-alt"></i>
            @endif
        </div>

        <!-- Heading -->
        <h3>Welcome Back</h3>
        <p class="auth-subtitle">Sign in to your account to continue</p>

        <script>
            const facebook = "{{ route('social_login', 'facebook') }}";
            const google = "{{ route('social_login', 'google') }}";
            const twitter = "{{ route('social_login', 'twitter-oauth-2') }}";
            const linkedin = "{{ route('social_login', 'linkedin-openid') }}";
        </script>

        <!-- Social Login Buttons -->
        @if ($socialAuthSettings->google_status == 'enable')
            <button type="button" class="social-login-btn" onclick="window.location.href = google;">
                <img src="{{ asset('img/google.png') }}" alt="Google"/>
                @lang('auth.signInGoogle')
            </button>
        @endif
        @if ($socialAuthSettings->facebook_status == 'enable')
            <button type="button" class="social-login-btn" onclick="window.location.href = facebook;">
                <img src="{{ asset('img/fb.png') }}" alt="Facebook"/>
                @lang('auth.signInFacebook')
            </button>
        @endif
        @if ($socialAuthSettings->twitter_status == 'enable')
            <button type="button" class="social-login-btn" onclick="window.location.href = twitter;">
                <img src="{{ asset('img/twitter.png') }}" alt="Twitter"/>
                @lang('auth.signInTwitter')
            </button>
        @endif
        @if ($socialAuthSettings->linkedin_status == 'enable')
            <button type="button" class="social-login-btn" onclick="window.location.href = linkedin;">
                <img src="{{ asset('img/linkedin.png') }}" alt="LinkedIn"/>
                @lang('auth.signInLinkedin')
            </button>
        @endif

        @if ($socialAuthSettings->social_auth_enable)
            <div class="auth-divider">
                <span>@lang('auth.useEmail')</span>
            </div>
        @endif

        <!-- Email Field -->
        <div class="form-group">
            <label for="email">
                <i class="fas fa-envelope"></i>
                @lang('auth.email')
            </label>
            <div class="input-with-icon">
                <i class="fas fa-user"></i>
                <input tabindex="1" type="email" name="email"
                       class="form-control @error('email') is-invalid @enderror"
                       autofocus
                       value="{{request()->old('email')}}"
                       placeholder="Enter your email address" id="email">
            </div>
            @if ($errors->has('email'))
                <div class="invalid-feedback">{{ $errors->first('email') }}</div>
            @endif
        </div>

        @if ($socialAuthSettings->social_auth_enable_count>1 && !$errors->has('g-recaptcha-response'))
            <button type="submit" id="submit-next" class="btn-auth btn-primary-auth">
                @lang('auth.next')
                <i class="fas fa-arrow-right"></i>
            </button>

            @if ($company->allow_client_signup)
                <a href="{{ route('register') }}" id="signup-client-next" class="btn-auth btn-secondary-auth mt-3">
                    @lang('app.signUpAsClient')
                </a>
            @endif

        @endif

        <!-- Password Section -->
        <div id="password-section"
             @if ($socialAuthSettings->social_auth_enable_count > 1 && !$errors->has('g-recaptcha-response')) class="d-none" @endif>
            
            <div class="form-group">
                <label for="password">
                    <i class="fas fa-lock"></i>
                    @lang('app.password')
                </label>
                <div class="input-group">
                    <div class="input-with-icon w-100">
                        <i class="fas fa-key"></i>
                        <input type="password" name="password" id="password"
                               placeholder="Enter your password" tabindex="3"
                               class="form-control @error('password') is-invalid @enderror">
                        <button type="button" class="toggle-password" data-toggle="tooltip" data-original-title="@lang('app.viewPassword')">
                            <i class="fa fa-eye"></i>
                        </button>
                    </div>
                </div>
                @if ($errors->has('password'))
                    <div class="invalid-feedback">{{ $errors->first('password') }}</div>
                @endif
            </div>

            <!-- Remember Me & Forgot Password -->
            <div class="d-flex justify-content-between align-items-center mb-3">
                <div class="custom-checkbox">
                    <input id="checkbox-signup" type="checkbox" name="remember">
                    <label for="checkbox-signup">@lang('app.rememberMe')</label>
                </div>
                <a href="{{ url('forgot-password') }}" class="auth-link">@lang('app.forgotPassword')</a>
            </div>

            @if ($globalSetting->google_recaptcha_status == 'active')
                <div class="form-group" id="captcha_container"></div>
            @endif

            <input type="hidden" id="g_recaptcha" name="g_recaptcha">

            @if ($errors->has('g-recaptcha-response'))
                <div class="invalid-feedback d-block">{{ $errors->first('g-recaptcha-response') }}</div>
            @endif

            <!-- Login Button -->
            <button type="submit" id="submit-login" class="btn-auth btn-primary-auth">
                @lang('app.login')
                <i class="fas fa-arrow-right"></i>
            </button>

            <!-- Sign Up Link -->
            @if ($company->allow_client_signup)
                <div class="auth-footer">
                    Don't have an account?
                    <a href="{{ route('register') }}" class="auth-link">Sign up</a>
                </div>
            @endif

            <!-- Info Text -->
            <div class="info-text">
                <i class="fas fa-info-circle"></i>
                <span>Only administrators can access this panel</span>
            </div>
        </div>

        <input type="hidden" name="locale" value="{{ session()->has('locale') ? session('locale') : global_setting()->locale }}">
        <input type="hidden" id="current-latitude" name="current_latitude">
        <input type="hidden" id="current-longitude" name="current_longitude">
    </form>

    <x-slot name="scripts">

        <script>
            @if (isWorksuite() && ($company->attendance_status == 'active' && ($company->attendance_setting->radius_check == 'yes' || $company->attendance_setting->save_current_location == 'yes') ))
                function setCurrentLocation() {
                    const currentLatitude = document.getElementById("current-latitude");
                    const currentLongitude = document.getElementById("current-longitude");

                    function getLocation() {
                        if (navigator.geolocation) {
                            navigator.geolocation.getCurrentPosition(showPosition);
                        }
                    }

                    function showPosition(position) {
                        currentLatitude.value = position.coords.latitude;
                        currentLongitude.value = position.coords.longitude;
                    }
                    getLocation();

                }
                setCurrentLocation();
            @endif
        </script>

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

                $("form#login-form").submit(function () {
                    const button = $('form#login-form').find('#submit-login');

                    const text = '<span class="spinner-border spinner-border-sm" role="status" aria-hidden="true"></span> {{__('app.loading')}}';

                    button.prop("disabled", true);
                    button.html(text);
                });

                function handleFormSubmit(e) {
                    e.preventDefault();
                }

                $('#submit-next').click(function (event) {
                    event.preventDefault();
                    document.addEventListener('click', handleFormSubmit, false);

                    const url = "{{ route('check_email') }}";
                    $.easyAjax({
                        url: url,
                        container: '#login-form',
                        disableButton: true,
                        buttonSelector: "#submit-next",
                        type: "POST",
                        data: $('#login-form').serialize(),
                        success: function (response) {
                            if (response.status === 'success') {
                                $('#submit-next, #signup-client-next').remove();
                                $('#password-section').removeClass('d-none');
                                $("#password").focus();
                                document.removeEventListener('click', handleFormSubmit);
                            }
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
