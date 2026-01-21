@extends('layouts.landing')

@push('styles')
<style>
    /* Consultation Page Styles */
    .consultation-hero {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 100px 0 120px;
        position: relative;
        overflow: hidden;
    }

    .consultation-hero::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: url('data:image/svg+xml,<svg width="100" height="100" xmlns="http://www.w3.org/2000/svg"><circle cx="50" cy="50" r="2" fill="rgba(255,255,255,0.1)"/></svg>');
        opacity: 0.3;
    }

    .consultation-hero h1 {
        font-size: clamp(36px, 5vw, 56px);
        font-weight: 800;
        margin-bottom: 20px;
        position: relative;
        z-index: 2;
    }

    .consultation-hero p {
        font-size: clamp(18px, 2vw, 22px);
        opacity: 0.95;
        max-width: 700px;
        margin: 0 auto;
        position: relative;
        z-index: 2;
    }

    .consultation-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
        gap: 30px;
        padding: 60px 0;
    }

    .consultation-card {
        background: white;
        border-radius: 20px;
        overflow: hidden;
        box-shadow: 0 10px 30px rgba(0,0,0,0.08);
        transition: all 0.3s ease;
        border: 2px solid transparent;
        height: 100%;
        display: flex;
        flex-direction: column;
    }

    .consultation-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 20px 50px rgba(102, 126, 234, 0.2);
        border-color: #667eea;
    }

    .consultation-card-header {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        padding: 40px 30px;
        text-align: center;
        position: relative;
    }

    .consultation-icon {
        width: 80px;
        height: 80px;
        background: rgba(255,255,255,0.2);
        border-radius: 50%;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 36px;
        color: white;
        margin-bottom: 20px;
        backdrop-filter: blur(10px);
    }

    .consultation-badge {
        display: inline-block;
        background: rgba(255,255,255,0.2);
        color: white;
        padding: 6px 16px;
        border-radius: 20px;
        font-size: 13px;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .consultation-card-body {
        padding: 30px;
        flex: 1;
        display: flex;
        flex-direction: column;
    }

    .consultation-title {
        font-size: 24px;
        font-weight: 700;
        color: #2d3748;
        margin-bottom: 16px;
        text-align: center;
    }

    .consultation-price {
        text-align: center;
        margin-bottom: 24px;
    }

    .price-amount {
        font-size: 42px;
        font-weight: 800;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
    }

    .price-currency {
        font-size: 18px;
        color: #718096;
        font-weight: 600;
    }

    .consultation-description {
        color: #718096;
        line-height: 1.6;
        margin-bottom: 24px;
        text-align: center;
    }

    .consultation-features {
        list-style: none;
        padding: 0;
        margin: 0 0 24px 0;
        flex: 1;
    }

    .consultation-features li {
        padding: 12px 0;
        color: #4a5568;
        display: flex;
        align-items: center;
        gap: 12px;
        border-bottom: 1px solid #e2e8f0;
    }

    .consultation-features li:last-child {
        border-bottom: none;
    }

    .consultation-features li i {
        color: #48bb78;
        font-size: 18px;
        min-width: 20px;
    }

    .consultation-card-footer {
        padding: 0 30px 30px;
    }

    .btn-book-consultation {
        width: 100%;
        padding: 16px 32px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        border: none;
        border-radius: 12px;
        font-weight: 700;
        font-size: 16px;
        transition: all 0.3s ease;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
        text-decoration: none;
    }

    .btn-book-consultation:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
        color: white;
        text-decoration: none;
    }

    .empty-state {
        text-align: center;
        padding: 80px 20px;
    }

    .empty-state i {
        font-size: 80px;
        color: #cbd5e0;
        margin-bottom: 24px;
    }

    .empty-state h3 {
        font-size: 28px;
        font-weight: 700;
        color: #2d3748;
        margin-bottom: 12px;
    }

    .empty-state p {
        color: #718096;
        font-size: 18px;
    }

    @media (max-width: 768px) {
        .consultation-hero {
            padding: 60px 0 80px;
        }

        .consultation-grid {
            grid-template-columns: 1fr;
            gap: 20px;
            padding: 40px 0;
        }

        .consultation-card-header {
            padding: 30px 20px;
        }

        .consultation-card-body {
            padding: 20px;
        }

        .consultation-card-footer {
            padding: 0 20px 20px;
        }
    }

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

    .consultation-card {
        animation: fadeInUp 0.6s ease-out;
    }

    .consultation-card:nth-child(1) { animation-delay: 0.1s; }
    .consultation-card:nth-child(2) { animation-delay: 0.2s; }
    .consultation-card:nth-child(3) { animation-delay: 0.3s; }
</style>
@endpush

@section('content')

<!-- Hero Section -->
<section class="consultation-hero">
    <div class="container text-center">
        <h1>Consultation Services</h1>
        <p>Book a consultation session with our experts. Get personalized guidance for your academic and research needs.</p>
    </div>
</section>

<!-- Consultation Grid -->
<section>
    <div class="container">
        @if($products->count() > 0)
            <div class="consultation-grid">
                @foreach($products as $product)
                    <div class="consultation-card">
                        <div class="consultation-card-header">
                            <div class="consultation-icon">
                                <i class="fas fa-user-tie"></i>
                            </div>
                            <span class="consultation-badge">Consultation</span>
                        </div>
                        
                        <div class="consultation-card-body">
                            <h3 class="consultation-title">{{ $product->name }}</h3>
                            
                            <div class="consultation-price">
                                <span class="price-currency">TZS</span>
                                <span class="price-amount">{{ number_format($product->price, 0) }}</span>
                            </div>
                            
                            <p class="consultation-description">{{ Str::limit($product->description, 120) }}</p>
                            
                            <ul class="consultation-features">
                                <li><i class="fas fa-check-circle"></i> Expert Guidance</li>
                                <li><i class="fas fa-check-circle"></i> Personalized Session</li>
                                <li><i class="fas fa-check-circle"></i> Follow-up Support</li>
                                <li><i class="fas fa-check-circle"></i> Document Review</li>
                            </ul>
                        </div>
                        
                        <div class="consultation-card-footer">
                            @auth
                                <a href="{{ route('services.book', $product->id) }}" class="btn-book-consultation">
                                    <i class="fas fa-calendar-check"></i>
                                    <span>Book Consultation</span>
                                </a>
                            @else
                                <a href="{{ route('login') }}" class="btn-book-consultation">
                                    <i class="fas fa-sign-in-alt"></i>
                                    <span>Login to Book</span>
                                </a>
                            @endauth
                        </div>
                    </div>
                @endforeach
            </div>
        @else
            <div class="empty-state">
                <i class="fas fa-calendar-times"></i>
                <h3>No Consultation Packages Available</h3>
                <p>We're currently updating our consultation services. Please check back soon!</p>
            </div>
        @endif
    </div>
</section>

@endsection
