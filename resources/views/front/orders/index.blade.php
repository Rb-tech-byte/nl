@extends('layouts.landing')

@push('styles')
<style>
    /* ========== ORDERS PAGE STYLES ========== */
    
    /* Hero Section */
    .orders-hero {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 80px 0 100px;
        position: relative;
        overflow: hidden;
    }

    .orders-hero::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: url('data:image/svg+xml,<svg width="100" height="100" xmlns="http://www.w3.org/2000/svg"><circle cx="50" cy="50" r="2" fill="rgba(255,255,255,0.1)"/></svg>');
        opacity: 0.3;
    }

    .orders-hero h1 {
        font-size: clamp(32px, 5vw, 48px);
        font-weight: 800;
        margin-bottom: 16px;
        position: relative;
        z-index: 2;
    }

    .orders-hero p {
        font-size: clamp(16px, 2vw, 20px);
        opacity: 0.95;
        max-width: 600px;
        margin: 0 auto 32px;
        position: relative;
        z-index: 2;
    }

    /* Process Section */
    .process-section {
        padding: 80px 0;
        background: #f7fafc;
    }

    .section-title {
        text-align: center;
        margin-bottom: 60px;
    }

    .section-title h2 {
        font-size: clamp(28px, 4vw, 42px);
        font-weight: 800;
        color: #2d3748;
        margin-bottom: 16px;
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

    /* Step Cards */
    .step-card {
        background: white;
        border-radius: 20px;
        padding: 40px 30px;
        text-align: center;
        box-shadow: 0 10px 30px rgba(0,0,0,0.08);
        height: 100%;
        transition: all 0.3s ease;
        border: 2px solid transparent;
        position: relative;
        overflow: hidden;
    }

    .step-card::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
        transition: left 0.5s;
    }

    .step-card:hover::before {
        left: 100%;
    }

    .step-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 20px 50px rgba(102, 126, 234, 0.2);
        border-color: #667eea;
    }

    .step-number {
        width: 60px;
        height: 60px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        border-radius: 50%;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 24px;
        font-weight: 800;
        margin-bottom: 24px;
        box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
    }

    .step-icon {
        font-size: 48px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        margin-bottom: 24px;
        display: inline-block;
        transition: transform 0.3s ease;
    }

    .step-card:hover .step-icon {
        transform: scale(1.1);
    }

    .step-card h5 {
        font-size: 22px;
        font-weight: 700;
        color: #2d3748;
        margin-bottom: 16px;
    }

    .step-card p {
        color: #718096;
        line-height: 1.6;
        margin: 0;
    }

    /* Arrow Connector */
    .step-arrow {
        display: flex;
        align-items: center;
        justify-content: center;
        color: #cbd5e0;
        font-size: 32px;
    }

    /* CTA Section */
    .cta-section {
        background: linear-gradient(135deg, #1a202c 0%, #2d3748 100%);
        color: white;
        padding: 80px 0;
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

    .cta-section h3 {
        font-size: clamp(28px, 4vw, 42px);
        font-weight: 800;
        margin-bottom: 16px;
    }

    .cta-section p {
        font-size: 20px;
        opacity: 0.9;
        margin-bottom: 40px;
        max-width: 600px;
        margin-left: auto;
        margin-right: auto;
    }

    .btn-cta {
        padding: 16px 40px;
        font-size: 18px;
        font-weight: 700;
        border-radius: 50px;
        transition: all 0.3s ease;
        text-decoration: none;
        display: inline-block;
        margin: 8px;
    }

    .btn-cta-primary {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
    }

    .btn-cta-primary:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(102, 126, 234, 0.5);
        color: white;
        text-decoration: none;
    }

    .btn-cta-secondary {
        background: white;
        color: #667eea;
        border: 2px solid white;
    }

    .btn-cta-secondary:hover {
        background: transparent;
        color: white;
        text-decoration: none;
    }

    /* Features Section */
    .features-section {
        padding: 80px 0;
        background: white;
    }

    .feature-item {
        display: flex;
        align-items: flex-start;
        margin-bottom: 32px;
        padding: 24px;
        background: #f7fafc;
        border-radius: 16px;
        transition: all 0.3s ease;
    }

    .feature-item:hover {
        background: white;
        box-shadow: 0 10px 30px rgba(0,0,0,0.08);
        transform: translateX(10px);
    }

    .feature-icon-box {
        min-width: 60px;
        height: 60px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 24px;
        margin-right: 20px;
    }

    .feature-item h6 {
        font-size: 18px;
        font-weight: 700;
        color: #2d3748;
        margin-bottom: 8px;
    }

    .feature-item p {
        color: #718096;
        margin: 0;
        line-height: 1.6;
    }

    /* Responsive */
    @media (max-width: 768px) {
        .orders-hero {
            padding: 60px 0 80px;
        }

        .process-section,
        .features-section,
        .cta-section {
            padding: 60px 0;
        }

        .step-card {
            margin-bottom: 24px;
        }

        .step-arrow {
            display: none;
        }

        .btn-cta {
            display: block;
            width: 100%;
            margin: 8px 0;
        }

        .feature-item {
            flex-direction: column;
            text-align: center;
        }

        .feature-icon-box {
            margin: 0 auto 16px;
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
</style>
@endpush

@section('content')

<!-- Hero Section -->
<section class="orders-hero">
    <div class="container text-center">
        <h1>Simple Ordering Process</h1>
        <p>Get started with our streamlined ordering system in just three easy steps</p>
    </div>
</section>

<!-- Process Steps Section -->
<section class="process-section">
    <div class="container">
        <div class="section-title">
            <h2>How It Works</h2>
            <p>Follow these simple steps to place your order and track your progress</p>
        </div>

        <div class="row align-items-center">
            <!-- Step 1 -->
            <div class="col-lg-4 col-md-6 mb-4">
                <div class="step-card">
                    <div class="step-number">1</div>
                    <div class="step-icon">
                        <i class="fas fa-user-plus"></i>
                    </div>
                    <h5>Register / Login</h5>
                    <p>Create your account or sign in to access our secure client portal and manage your orders</p>
                </div>
            </div>

            <!-- Arrow -->
            <div class="col-lg-1 d-none d-lg-block">
                <div class="step-arrow">
                    <i class="fas fa-arrow-right"></i>
                </div>
            </div>

            <!-- Step 2 -->
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="step-card">
                    <div class="step-number">2</div>
                    <div class="step-icon">
                        <i class="fas fa-search"></i>
                    </div>
                    <h5>Choose Service</h5>
                    <p>Browse our consultations and services, select what you need, and add to your cart</p>
                </div>
            </div>

            <!-- Arrow -->
            <div class="col-lg-1 d-none d-lg-block">
                <div class="step-arrow">
                    <i class="fas fa-arrow-right"></i>
                </div>
            </div>

            <!-- Step 3 -->
            <div class="col-lg-3 col-md-6 mb-4">
                <div class="step-card">
                    <div class="step-number">3</div>
                    <div class="step-icon">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <h5>Track Order</h5>
                    <p>Complete payment and monitor your order progress in real-time through your dashboard</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Features Section -->
<section class="features-section">
    <div class="container">
        <div class="section-title">
            <h2>Why Choose Us</h2>
            <p>Experience the benefits of our professional service platform</p>
        </div>

        <div class="row">
            <div class="col-lg-6 mb-4">
                <div class="feature-item">
                    <div class="feature-icon-box">
                        <i class="fas fa-shield-alt"></i>
                    </div>
                    <div>
                        <h6>Secure Payments</h6>
                        <p>Your transactions are protected with industry-standard encryption and security measures</p>
                    </div>
                </div>
            </div>

            <div class="col-lg-6 mb-4">
                <div class="feature-item">
                    <div class="feature-icon-box">
                        <i class="fas fa-clock"></i>
                    </div>
                    <div>
                        <h6>Real-Time Tracking</h6>
                        <p>Monitor your order status and progress with live updates and notifications</p>
                    </div>
                </div>
            </div>

            <div class="col-lg-6 mb-4">
                <div class="feature-item">
                    <div class="feature-icon-box">
                        <i class="fas fa-headset"></i>
                    </div>
                    <div>
                        <h6>24/7 Support</h6>
                        <p>Our dedicated support team is always available to assist you with any questions</p>
                    </div>
                </div>
            </div>

            <div class="col-lg-6 mb-4">
                <div class="feature-item">
                    <div class="feature-icon-box">
                        <i class="fas fa-file-invoice"></i>
                    </div>
                    <div>
                        <h6>Instant Invoices</h6>
                        <p>Receive detailed invoices immediately after payment with download options</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- CTA Section -->
<section class="cta-section">
    <div class="cta-content">
        <div class="container">
            <h3>Ready to Get Started?</h3>
            <p>Join thousands of satisfied customers who trust us with their academic needs</p>
            <a href="{{ url('login') }}" class="btn-cta btn-cta-primary">
                <i class="fas fa-sign-in-alt mr-2"></i>
                Login to Dashboard
            </a>
            <a href="{{ route('public.services') }}" class="btn-cta btn-cta-secondary">
                <i class="fas fa-th-large mr-2"></i>
                View Services
            </a>
        </div>
    </div>
</section>

@endsection
