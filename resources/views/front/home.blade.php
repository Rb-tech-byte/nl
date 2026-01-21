@extends('layouts.landing')

@push('styles')
<style>
    /* ========== MODERN ANIMATIONS ========== */
    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(30px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    @keyframes fadeInLeft {
        from {
            opacity: 0;
            transform: translateX(-30px);
        }
        to {
            opacity: 1;
            transform: translateX(0);
        }
    }

    @keyframes fadeInRight {
        from {
            opacity: 0;
            transform: translateX(30px);
        }
        to {
            opacity: 1;
            transform: translateX(0);
        }
    }

    @keyframes float {
        0%, 100% {
            transform: translateY(0);
        }
        50% {
            transform: translateY(-20px);
        }
    }

    @keyframes pulse {
        0%, 100% {
            transform: scale(1);
        }
        50% {
            transform: scale(1.05);
        }
    }

    @keyframes shimmer {
        0% {
            background-position: -1000px 0;
        }
        100% {
            background-position: 1000px 0;
        }
    }

    .animate-on-scroll {
        opacity: 0;
        animation: fadeInUp 0.8s ease-out forwards;
    }

    .animate-delay-1 { animation-delay: 0.1s; }
    .animate-delay-2 { animation-delay: 0.2s; }
    .animate-delay-3 { animation-delay: 0.3s; }
    .animate-delay-4 { animation-delay: 0.4s; }

    /* ========== HERO SECTION ========== */
    .hero-section {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 80px 0 100px;
        position: relative;
        overflow: hidden;
        text-align: center;
    }

    .hero-section::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: rgba(0, 0, 0, 0.5);
        z-index: 1;
    }

    .hero-content {
        position: relative;
        z-index: 2;
    }

    .hero-content h1 {
        font-size: clamp(32px, 5vw, 56px);
        font-weight: 800;
        margin-bottom: 24px;
        line-height: 1.2;
        animation: fadeInLeft 1s ease-out;
    }

    .hero-content .highlight {
        background: linear-gradient(120deg, #ffd700 0%, #ffed4e 100%);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
    }

    .hero-content p {
        font-size: clamp(16px, 2vw, 20px);
        opacity: 0.95;
        margin-bottom: 32px;
        max-width: 600px;
        animation: fadeInLeft 1s ease-out 0.2s backwards;
    }

    .hero-buttons {
        animation: fadeInLeft 1s ease-out 0.4s backwards;
    }

    .hero-buttons .btn {
        margin: 8px 8px 8px 0;
        padding: 14px 32px;
        font-size: 16px;
        font-weight: 600;
        border-radius: 50px;
        transition: all 0.3s ease;
        box-shadow: 0 4px 15px rgba(0,0,0,0.2);
    }

    .hero-buttons .btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(0,0,0,0.3);
    }

    .hero-image {
        position: relative;
        animation: fadeInRight 1s ease-out 0.3s backwards;
    }

    .hero-image img {
        max-width: 100%;
        border-radius: 20px;
        box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        animation: float 6s ease-in-out infinite;
    }

    /* ========== FEATURES SECTION ========== */
    .features-section {
        margin-top: -60px;
        padding-bottom: 100px;
        position: relative;
        z-index: 10;
    }

    .feature-card {
        background: white;
        padding: 40px 30px;
        border-radius: 20px;
        text-align: center;
        box-shadow: 0 10px 40px rgba(0,0,0,0.08);
        height: 100%;
        transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        border: 2px solid transparent;
        position: relative;
        overflow: hidden;
    }

    .feature-card::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
        transition: left 0.5s;
    }

    .feature-card:hover::before {
        left: 100%;
    }

    .feature-card:hover {
        transform: translateY(-15px) scale(1.02);
        box-shadow: 0 20px 60px rgba(102, 126, 234, 0.25);
        border-color: #667eea;
    }

    .feature-icon {
        width: 80px;
        height: 80px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border-radius: 20px;
        font-size: 32px;
        margin-bottom: 24px;
        transition: all 0.3s ease;
    }

    .feature-card:hover .feature-icon {
        transform: rotateY(360deg);
    }

    .feature-card h5 {
        font-weight: 700;
        margin-bottom: 16px;
        color: #2d3748;
        font-size: 20px;
    }

    .feature-card p {
        color: #718096;
        line-height: 1.6;
    }

    /* ========== SERVICES SECTION ========== */
    .services-section {
        padding: 100px 0;
        background: linear-gradient(180deg, #f7fafc 0%, #edf2f7 100%);
    }

    .section-title {
        text-align: center;
        margin-bottom: 60px;
    }

    .section-title h2 {
        font-weight: 800;
        font-size: clamp(32px, 4vw, 48px);
        margin-bottom: 16px;
        color: #2d3748;
        position: relative;
        display: inline-block;
    }

    .section-title h2::after {
        content: '';
        position: absolute;
        bottom: -10px;
        left: 50%;
        transform: translateX(-50%);
        width: 80px;
        height: 4px;
        background: linear-gradient(90deg, #667eea, #764ba2);
        border-radius: 2px;
    }

    .section-title p {
        color: #718096;
        font-size: 18px;
        max-width: 600px;
        margin: 24px auto 0;
    }

    .service-card {
        background: white;
        border-radius: 20px;
        padding: 40px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.05);
        margin-bottom: 30px;
        transition: all 0.3s ease;
        border: 2px solid transparent;
        height: 100%;
    }

    .service-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 20px 50px rgba(0,0,0,0.1);
        border-color: #667eea;
    }

    .service-icon {
        font-size: 48px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        margin-bottom: 24px;
        display: inline-block;
    }

    .service-card h5 {
        font-weight: 700;
        color: #2d3748;
        margin-bottom: 16px;
        font-size: 22px;
    }

    .service-card p {
        color: #718096;
        line-height: 1.7;
        margin-bottom: 24px;
    }

    .btn-learn {
        display: inline-block;
        padding: 10px 24px;
        border: 2px solid #e2e8f0;
        border-radius: 25px;
        color: #667eea;
        font-weight: 600;
        text-decoration: none;
        transition: all 0.3s ease;
    }

    .btn-learn:hover {
        background: #667eea;
        color: white;
        border-color: #667eea;
        text-decoration: none;
    }

    /* ========== ABOUT SECTION ========== */
    .about-section {
        padding: 100px 0;
        background: white;
    }

    .about-img-wrapper {
        position: relative;
    }

    .about-img-circle {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        width: 100%;
        max-width: 400px;
        aspect-ratio: 1;
        border-radius: 30px;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto;
        box-shadow: 0 20px 60px rgba(102, 126, 234, 0.3);
        animation: pulse 3s ease-in-out infinite;
    }

    .about-img-circle i {
        font-size: 120px;
        color: white;
    }

    .about-content h2 {
        font-weight: 800;
        font-size: clamp(28px, 4vw, 42px);
        color: #2d3748;
        margin-bottom: 16px;
    }

    .about-content h6 {
        color: #667eea;
        font-weight: 600;
        font-size: 18px;
        margin-bottom: 24px;
    }

    .about-content p {
        color: #718096;
        line-height: 1.8;
        margin-bottom: 32px;
        font-size: 16px;
    }

    .about-list-item {
        display: flex;
        align-items: center;
        margin-bottom: 16px;
        padding: 12px;
        background: #f7fafc;
        border-radius: 10px;
        transition: all 0.3s ease;
    }

    .about-list-item:hover {
        background: #edf2f7;
        transform: translateX(10px);
    }

    .about-list-item i {
        color: #48bb78;
        font-size: 20px;
        margin-right: 12px;
    }

    /* ========== OBJECTIVES SECTION ========== */
    .objectives-section {
        padding: 100px 0;
        background: linear-gradient(180deg, #f7fafc 0%, white 100%);
    }

    .objective-item {
        display: flex;
        align-items: flex-start;
        margin-bottom: 24px;
        padding: 30px;
        background: white;
        border: 2px solid #e2e8f0;
        border-radius: 16px;
        transition: all 0.3s ease;
    }

    .objective-item:hover {
        border-color: #667eea;
        box-shadow: 0 10px 30px rgba(102, 126, 234, 0.1);
        transform: translateX(10px);
    }

    .obj-icon {
        min-width: 60px;
        height: 60px;
        margin-right: 20px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        font-size: 28px;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 12px;
    }

    .objective-item h5 {
        font-weight: 700;
        color: #2d3748;
        margin-bottom: 8px;
        font-size: 20px;
    }

    .objective-item p {
        color: #718096;
        margin: 0;
        line-height: 1.6;
    }

    /* ========== STATS SECTION ========== */
    .stats-section {
        padding: 80px 0;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        position: relative;
        overflow: hidden;
    }

    .stats-section::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: url('data:image/svg+xml,<svg width="100" height="100" xmlns="http://www.w3.org/2000/svg"><circle cx="50" cy="50" r="2" fill="rgba(255,255,255,0.1)"/></svg>');
        opacity: 0.3;
    }

    .stat-item {
        position: relative;
        z-index: 2;
        padding: 20px;
    }

    .stat-item h3 {
        font-size: clamp(36px, 5vw, 56px);
        font-weight: 800;
        margin-bottom: 8px;
        color: white;
    }

    .stat-item p {
        font-size: 18px;
        opacity: 0.9;
        margin: 0;
    }

    /* ========== CTA SECTION ========== */
    .cta-section {
        background: linear-gradient(135deg, #1a202c 0%, #2d3748 100%);
        color: white;
        padding: 100px 0;
        text-align: center;
        position: relative;
        overflow: hidden;
    }

    .cta-section::before {
        content: '';
        position: absolute;
        top: -50%;
        left: -50%;
        width: 200%;
        height: 200%;
        background: radial-gradient(circle, rgba(102, 126, 234, 0.1) 0%, transparent 70%);
        animation: pulse 4s ease-in-out infinite;
    }

    .cta-content {
        position: relative;
        z-index: 2;
    }

    .cta-section h2 {
        font-size: clamp(32px, 4vw, 48px);
        font-weight: 800;
        margin-bottom: 20px;
    }

    .cta-section p {
        font-size: 20px;
        opacity: 0.9;
        margin-bottom: 40px;
        max-width: 600px;
        margin-left: auto;
        margin-right: auto;
    }

    /* ========== RESPONSIVE DESIGN (Mobile First) ========== */
    @media (max-width: 768px) {
        .hero-section {
            padding: 80px 0 120px;
        }

        .features-section {
            margin-top: -60px;
        }

        .feature-card,
        .service-card {
            margin-bottom: 20px;
        }

        .about-img-circle {
            max-width: 280px;
            margin-bottom: 40px;
        }

        .objective-item {
            padding: 20px;
        }

        .obj-icon {
            min-width: 50px;
            height: 50px;
            font-size: 24px;
        }
    }

    @media (max-width: 576px) {
        .hero-buttons .btn {
            display: block;
            width: 100%;
            margin: 8px 0;
        }

        .about-list-item {
            font-size: 14px;
        }
    }

    /* ========== UTILITY CLASSES ========== */
    .full-width {
        width: 100%;
        max-width: 100%;
        padding-left: 0;
        padding-right: 0;
    }

    .container-fluid-custom {
        padding-left: 5%;
        padding-right: 5%;
    }

    /* ========== OBJECTIVES SECTION ========== */
    .objectives-section {
        padding: 100px 0;
        background: #f7fafc;
    }

    .objective-card {
        background: white;
        border-radius: 16px;
        padding: 30px;
        display: flex;
        align-items: flex-start;
        gap: 20px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.06);
        transition: all 0.3s ease;
        height: 100%;
        border: 2px solid transparent;
    }

    .objective-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 40px rgba(102, 126, 234, 0.15);
        border-color: #667eea;
    }

    .objective-icon {
        width: 70px;
        height: 70px;
        min-width: 70px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 32px;
        color: white;
        flex-shrink: 0;
    }

    .objective-content h5 {
        font-weight: 700;
        color: #2d3748;
        margin-bottom: 8px;
        font-size: 20px;
    }

    .objective-content p {
        color: #718096;
        margin: 0 0 12px 0;
        line-height: 1.6;
        font-size: 15px;
    }

    .btn-learn-objective {
        color: #667eea;
        font-weight: 600;
        text-decoration: none;
        font-size: 14px;
        display: inline-flex;
        align-items: center;
        transition: all 0.3s ease;
    }

    .btn-learn-objective:hover {
        color: #764ba2;
        transform: translateX(5px);
        text-decoration: none;
    }
</style>
@endpush

@section('content')

<!-- Hero Section -->
<section class="hero-section" style="@if($landingPageSetting->hero_background_image) background-image: url('{{ $landingPageSetting->hero_background_image }}'); background-size: cover; background-position: center; @endif">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-10 hero-content">
                <h1>{!! $landingPageSetting->hero_heading ?? 'Transform Your <span class="highlight">Academic Journey</span>' !!}</h1>
                <p class="mx-auto">{{ $landingPageSetting->hero_text ?? 'Professional research support, expert guidance, and comprehensive academic services designed to help you excel in your studies.' }}</p>
                <div class="hero-buttons justify-content-center d-flex">
                    @if($landingPageSetting->hero_button_text)
                    <a href="{{ $landingPageSetting->hero_button_link ? url($landingPageSetting->hero_button_link) : url('register') }}" class="btn btn-light">
                        {{ $landingPageSetting->hero_button_text }}
                        <i class="fas fa-arrow-right ml-2"></i>
                    </a>
                    @endif
                    
                    @if(isset($landingPageSetting->hero_button_2_text) && $landingPageSetting->hero_button_2_text)
                    <a href="{{ $landingPageSetting->hero_button_2_link ? url($landingPageSetting->hero_button_2_link) : url('login') }}" class="btn btn-outline-light ml-2">
                        {{ $landingPageSetting->hero_button_2_text }}
                    </a>
                    @endif
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Features Grid -->
<section class="features-section">
    <div class="container">
        <div class="row">
            @if(isset($landingPageSetting->features) && is_array($landingPageSetting->features))
                @foreach($landingPageSetting->features as $index => $feature)
                <div class="col-lg-3 col-md-6 mb-4 animate-on-scroll animate-delay-{{ ($index % 4) + 1 }}">
                    <div class="feature-card">
                        <div class="feature-icon"><i class="{{ $feature['icon'] }}"></i></div>
                        <h5>{{ $feature['title'] }}</h5>
                        <p>{{ $feature['text'] }}</p>
                    </div>
                </div>
                @endforeach
            @else
                <!-- Default Features -->
                <div class="col-lg-3 col-md-6 mb-4 animate-on-scroll animate-delay-1">
                    <div class="feature-card">
                        <div class="feature-icon"><i class="fas fa-graduation-cap"></i></div>
                        <h5>Expert Guidance</h5>
                        <p>Professional academic support from experienced researchers</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6 mb-4 animate-on-scroll animate-delay-2">
                    <div class="feature-card">
                        <div class="feature-icon"><i class="fas fa-clock"></i></div>
                        <h5>24/7 Support</h5>
                        <p>Round-the-clock assistance whenever you need it</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6 mb-4 animate-on-scroll animate-delay-3">
                    <div class="feature-card">
                        <div class="feature-icon"><i class="fas fa-chart-line"></i></div>
                        <h5>Quality Assured</h5>
                        <p>Guaranteed high-quality research and writing services</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6 mb-4 animate-on-scroll animate-delay-4">
                    <div class="feature-card">
                        <div class="feature-icon"><i class="fas fa-shield-alt"></i></div>
                        <h5>Confidential</h5>
                        <p>Your privacy and data security are our top priority</p>
                    </div>
                </div>
            @endif
        </div>
    </div>
</section>

<!-- Services Section -->
<section class="services-section">
    <div class="container">
        <div class="section-title">
            <h2>Our Services</h2>
            <p>Comprehensive consultancy solutions tailored to your specific needs and requirements</p>
        </div>
        <div class="row">
            @if(isset($services) && $services->count() > 0)
                @foreach($services as $service)
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="service-card">
                        <div class="service-icon">
                            <i class="bi bi-{{ $service->icon ?? 'briefcase' }}"></i>
                        </div>
                        <h5>{{ $service->title }}</h5>
                        <p>{{ $service->short_description }}</p>
                        <a href="{{ route('front.service', $service->slug) }}" class="btn-learn">
                            Learn More <i class="fas fa-arrow-right ml-2"></i>
                        </a>
                    </div>
                </div>
                @endforeach
            @else
                <!-- Default Services -->
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="service-card">
                        <div class="service-icon"><i class="bi bi-book"></i></div>
                        <h5>Research Consultation</h5>
                        <p>Professional research support from idea to publication</p>
                        <a href="#" class="btn-learn">Learn More <i class="fas fa-arrow-right ml-2"></i></a>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="service-card">
                        <div class="service-icon"><i class="bi bi-bar-chart"></i></div>
                        <h5>Data Analysis</h5>
                        <p>Expert statistical analysis and data visualization</p>
                        <a href="#" class="btn-learn">Learn More <i class="fas fa-arrow-right ml-2"></i></a>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="service-card">
                        <div class="service-icon"><i class="bi bi-people"></i></div>
                        <h5>Recruitment Services</h5>
                        <p>Connecting talent with opportunity across Tanzania</p>
                        <a href="#" class="btn-learn">Learn More <i class="fas fa-arrow-right ml-2"></i></a>
                    </div>
                </div>
            @endif
        </div>
    </div>
</section>

<!-- Objectives Section -->
<section class="objectives-section bg-light">
    <div class="container">
        <div class="section-title">
            <h2>Our Objectives</h2>
            <p>Our commitment to advancing academic excellence and student success</p>
        </div>
        <div class="row">
            @if(isset($objectives) && $objectives->count() > 0)
                @foreach($objectives as $objective)
                <div class="col-lg-6 mb-4">
                    <div class="objective-card">
                        <div class="objective-icon">
                            <i class="bi bi-{{ $objective->icon ?? 'bullseye' }}"></i>
                        </div>
                        <div class="objective-content">
                            <h5>{{ $objective->title }}</h5>
                            <p>{{ $objective->description }}</p>
                            <a href="{{ route('front.objective', $objective->slug) }}" class="btn-learn-objective">
                                Learn More <i class="fas fa-arrow-right ml-2"></i>
                            </a>
                        </div>
                    </div>
                </div>
                @endforeach
            @else
                <!-- Default Objectives -->
                <div class="col-lg-6 mb-4">
                    <div class="objective-card">
                        <div class="objective-icon">
                            <i class="bi bi-award"></i>
                        </div>
                        <div class="objective-content">
                            <h5>Academic Excellence</h5>
                            <p>Helping students achieve their best scores</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 mb-4">
                    <div class="objective-card">
                        <div class="objective-icon">
                            <i class="bi bi-globe"></i>
                        </div>
                        <div class="objective-content">
                            <h5>Accessible Research</h5>
                            <p>Making research resources available to all</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 mb-4">
                    <div class="objective-card">
                        <div class="objective-icon">
                            <i class="bi bi-lightbulb"></i>
                        </div>
                        <div class="objective-content">
                            <h5>Innovation & Learning</h5>
                            <p>Fostering a culture of continuous improvements</p>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 mb-4">
                    <div class="objective-card">
                        <div class="objective-icon">
                            <i class="bi bi-people"></i>
                        </div>
                        <div class="objective-content">
                            <h5>Student Support</h5>
                            <p>Guiding you every step of the way</p>
                        </div>
                    </div>
                </div>
            @endif
        </div>
    </div>
</section>

<!-- About Section -->
<section class="about-section">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-7 about-content mb-5 mb-lg-0">
                <h2>{{ $landingPageSetting->about['heading'] ?? 'About Wolinet -tech' }}</h2>
                <h6>{{ $landingPageSetting->about['subheading'] ?? 'Empowering Your Research Journey' }}</h6>
                <p>
                    {{ $landingPageSetting->about['content'] ?? 'At Wolinet -tech, we are dedicated to empowering students and researchers with professional academic support services. Our team of experienced professionals is committed to helping you achieve academic excellence through quality research, writing, and consultation services.' }}
                </p>
                <div class="row">
                    @if(isset($landingPageSetting->about['list']) && is_array($landingPageSetting->about['list']))
                        @foreach($landingPageSetting->about['list'] as $item)
                        <div class="col-md-6 mb-3">
                            <div class="about-list-item">
                                <i class="fa fa-check-circle"></i>
                                <span>{{ $item }}</span>
                            </div>
                        </div>
                        @endforeach
                    @else
                        <div class="col-md-6 mb-3">
                            <div class="about-list-item">
                                <i class="fa fa-check-circle"></i>
                                <span>Expert Academic Writers</span>
                            </div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <div class="about-list-item">
                                <i class="fa fa-check-circle"></i>
                                <span>Plagiarism-Free Content</span>
                            </div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <div class="about-list-item">
                                <i class="fa fa-check-circle"></i>
                                <span>Timely Delivery</span>
                            </div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <div class="about-list-item">
                                <i class="fa fa-check-circle"></i>
                                <span>Affordable Pricing</span>
                            </div>
                        </div>
                    @endif
                </div>
                <div class="mt-4">
                    <a href="{{ route('public.consultation') }}" class="btn btn-primary-custom btn-custom">Free Consultation</a>
                    <a href="#" class="btn btn-outline-custom btn-custom ml-2">Learn More</a>
                </div>
            </div>
            <div class="col-lg-5 text-center">
                <div class="about-img-wrapper">
                    <div class="about-img-circle">
                        <i class="fa fa-graduation-cap"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Stats Section -->
<section class="stats-section">
    <div class="container">
        <div class="row text-center">
             @if(isset($landingPageSetting->stats) && is_array($landingPageSetting->stats))
                @foreach($landingPageSetting->stats as $stat)
                <div class="col-lg-3 col-md-6 mb-4 mb-lg-0">
                    <div class="stat-item">
                        <h3>{{ $stat['number'] }}</h3>
                        <p>{{ $stat['label'] }}</p>
                    </div>
                </div>
                @endforeach
            @else
                <div class="col-lg-3 col-md-6 mb-4 mb-lg-0">
                    <div class="stat-item">
                        <h3>5000+</h3>
                        <p>Satisfied Students</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6 mb-4 mb-lg-0">
                    <div class="stat-item">
                        <h3>98%</h3>
                        <p>Success Rate</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6 mb-4 mb-lg-0">
                    <div class="stat-item">
                        <h3>50+</h3>
                        <p>Expert Writers</p>
                    </div>
                </div>
                <div class="col-lg-3 col-md-6 mb-4 mb-lg-0">
                    <div class="stat-item">
                        <h3>24/7</h3>
                        <p>Support Available</p>
                    </div>
                </div>
            @endif
        </div>
    </div>
</section>

<!-- CTA Section -->
<section class="cta-section">
    <div class="cta-content">
        <div class="container">
            <h2>{{ $landingPageSetting->cta['title'] ?? 'Ready to Excel in Your Studies?' }}</h2>
            <p>{{ $landingPageSetting->cta['text'] ?? 'Join thousands of students who trust us with their academic success' }}</p>
            <a href="{{ $landingPageSetting->cta['button_link'] ? url($landingPageSetting->cta['button_link']) : url('register') }}" class="btn btn-light btn-custom">
                {{ $landingPageSetting->cta['button_text'] ?? 'Get Started Today' }}
                <i class="fas fa-arrow-right ml-2"></i>
            </a>
            <a href="{{ route('public.consultation') }}" class="btn btn-outline-light btn-custom ml-2">
                Free Consultation
            </a>
        </div>
    </div>
</section>

@endsection

@push('scripts')
<script>
// Intersection Observer for scroll animations
document.addEventListener('DOMContentLoaded', function() {
    const observerOptions = {
        threshold: 0.1,
        rootMargin: '0px 0px -50px 0px'
    };

    const observer = new IntersectionObserver(function(entries) {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.style.opacity = '1';
                observer.unobserve(entry.target);
            }
        });
    }, observerOptions);

    document.querySelectorAll('.animate-on-scroll').forEach(el => {
        observer.observe(el);
    });
});
</script>
@endpush
