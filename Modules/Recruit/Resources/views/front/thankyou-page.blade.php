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

    <style>
        :root {
            --primary-color: {{ $recruitSetting->primary_color ?? '#2563eb' }};
        }

        body {
            background-color: #f8fafc;
            color: #334155;
            font-family: 'Inter', sans-serif;
        }

        .front-header {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid #e2e8f0;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
            padding-top: 1rem;
            padding-bottom: 1rem;
        }

        .company-logo-header {
            height: 48px;
            width: auto;
            border-radius: 8px;
        }
        
        .main-content-card {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
            overflow: hidden;
            border: 1px solid #f1f5f9;
        }

        .banner-header {
            height: 160px;
            background-size: cover;
            background-position: center;
            position: relative;
        }

        .banner-overlay {
            background: linear-gradient(to bottom, rgba(0,0,0,0) 0%, rgba(0,0,0,0.4) 100%);
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
        }

        .banner-color {
            height: 160px;
            background-color: {{ $setting->background_color ?? '#4f46e5' }};
            position: relative;
        }

        .thank-you-icon {
            font-size: 5rem;
            color: var(--primary-color);
            margin-bottom: 1.5rem;
        }
        
        .thank-you-title {
            font-size: 2.5rem;
            font-weight: 800;
            color: #1e293b;
            margin-bottom: 1rem;
        }
        
        .thank-you-text {
            font-size: 1.1rem;
            color: #64748b;
            line-height: 1.6;
        }
        
        .btn-home {
             background-color: var(--primary-color);
             border-color: var(--primary-color);
             color: white;
             padding: 0.75rem 2rem;
             border-radius: 8px;
             font-weight: 600;
             transition: all 0.2s;
        }
        
        .btn-home:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
            color: white;
            filter: brightness(110%);
        }

    </style>

    @section('content')

        <section class="py-5">
            <div class="container">
                <div class="main-content-card">
                    
                    <div class="@if($setting->type == 'bg-image') banner-header @else banner-color @endif"
                         @if($setting->type == 'bg-image') style="background-image: url({{ $setting->getBgImageUrlAttribute() }})" @endif
                         id="bannerImg">
                         <div class="banner-overlay"></div>
                    </div>

                    <div class="text-center py-5 px-4">
                        <div class="mb-4">
                            <i class="fa fa-check-circle thank-you-icon"></i>
                        </div>
                        <h1 class="thank-you-title">@lang('recruit::modules.front.thankyou')</h1>
                        <p class="thank-you-text mb-5">
                            @lang('recruit::modules.front.frontNote')
                        </p>
                        
                        <a href="{{ route('job_opening', $company->hash) }}" class="btn btn-home">
                            <i class="fa fa-arrow-left mr-2"></i> @lang('recruit::modules.front.viewJob')
                        </a>
                    </div>
                </div>
            </div>
        </section>
    @endsection
@endif
