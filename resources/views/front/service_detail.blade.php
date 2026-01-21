@extends('layouts.landing')

@section('title', $service->title . ' - NL Consultants Tanzania')

@section('content')
<div class="service-detail-page">
    <!-- Hero Section -->
    <section class="service-hero bg-primary text-white py-5">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-8">
                    <h1 class="display-4 fw-bold mb-3">{{ $service->title }}</h1>
                    @if($service->short_description)
                        <p class="lead">{{ $service->short_description }}</p>
                    @endif
                </div>
                <div class="col-lg-4 text-lg-end">
                    @if($service->icon)
                        <i class="bi bi-{{ $service->icon }} display-1"></i>
                    @endif
                </div>
            </div>
        </div>
    </section>

    <!-- Service Content -->
    <section class="service-content py-5">
        <div class="container">
            <div class="row">
                <div class="col-lg-9">
                    <div class="content-wrapper">
                        {!! $service->content !!}
                    </div>

                    <!-- CTA Section -->
                    <div class="cta-box bg-light p-4 rounded mt-5">
                        <h3>Ready to Get Started?</h3>
                        <p>Contact us today to discuss how we can help you achieve your goals.</p>
                        <div class="d-flex gap-3 flex-wrap">
                            <a href="tel:+255757662630" class="btn btn-primary">
                                <i class="bi bi-telephone"></i> Call Us
                            </a>
                            <a href="mailto:info@nlconsultants.co.tz" class="btn btn-outline-primary">
                                <i class="bi bi-envelope"></i> Email Us
                            </a>
                        </div>
                    </div>
                </div>

                <!-- Sidebar -->
                <div class="col-lg-3">
                    <div class="sidebar">
                        <div class="card mb-4">
                            <div class="card-body">
                                <h5 class="card-title">Our Services</h5>
                                <ul class="list-unstyled">
                                    @php
                                        $allServices = \App\Models\ServicePage::active()->orderBy('order')->get();
                                    @endphp
                                    @foreach($allServices as $svc)
                                        <li class="mb-2">
                                            <a href="{{ route('front.service', $svc->slug) }}" 
                                               class="text-decoration-none {{ $svc->id == $service->id ? 'fw-bold text-primary' : '' }}">
                                                @if($svc->icon)
                                                    <i class="bi bi-{{ $svc->icon }}"></i>
                                                @endif
                                                {{ $svc->title }}
                                            </a>
                                        </li>
                                    @endforeach
                                </ul>
                            </div>
                        </div>

                        <div class="card">
                            <div class="card-body">
                                <h5 class="card-title">Contact Information</h5>
                                <p class="small mb-2">
                                    <i class="bi bi-geo-alt"></i> 16109 Kimara Bucha, Ubungo<br>
                                    Dar es Salaam, Tanzania
                                </p>
                                <p class="small mb-2">
                                    <i class="bi bi-telephone"></i> +255 757 662 630
                                </p>
                                <p class="small mb-2">
                                    <i class="bi bi-envelope"></i> info@nlconsultants.co.tz
                                </p>
                                <p class="small mb-0">
                                    <i class="bi bi-globe"></i> www.nlconsultants.co.tz
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</div>

<style>
.service-hero {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.service-content .content-wrapper {
    font-size: 1.05rem;
    line-height: 1.8;
}

.service-content h2 {
    color: #2d3748;
    margin-top: 2rem;
    margin-bottom: 1rem;
    font-weight: 700;
}

.service-content h3 {
    color: #4a5568;
    margin-top: 1.5rem;
    margin-bottom: 0.75rem;
    font-weight: 600;
}

.service-content h4 {
    color: #667eea;
    margin-top: 1.25rem;
    margin-bottom: 0.5rem;
    font-weight: 600;
}

.service-content h5 {
    color: #4a5568;
    margin-top: 1rem;
    margin-bottom: 0.5rem;
    font-weight: 600;
}

.service-content ul {
    margin-bottom: 1.5rem;
}

.service-content .service-block {
    background: #f7fafc;
    padding: 1.5rem;
    border-radius: 8px;
    margin-bottom: 2rem;
    border-left: 4px solid #667eea;
}

.service-content .lead {
    font-size: 1.25rem;
    font-weight: 400;
    color: #4a5568;
}

.service-content hr {
    border-color: #e2e8f0;
    margin: 2.5rem 0;
}

.cta-box {
    border: 2px solid #667eea;
}

.sidebar .card {
    box-shadow: 0 1px 3px rgba(0,0,0,0.1);
}

.sidebar a:hover {
    color: #667eea !important;
}

.contact-info {
    background: #f7fafc;
    padding: 1.5rem;
    border-radius: 8px;
    border-left: 4px solid #48bb78;
}
</style>
@endsection
