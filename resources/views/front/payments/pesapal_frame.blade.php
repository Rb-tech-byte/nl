@extends('layouts.landing')

@section('content')
    <section class="checkout-hero position-relative">
        <div class="container text-center">
            <h1 class="display-4 fw-bold mb-3">Complete Your Payment</h1>
            <p class="lead mb-0">Secure Payment via NL Consultants</p>
        </div>
    </section>

    <section class="section py-5 payment-section">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-10 col-12 p-0 p-lg-3">
                    <div class="card shadow-sm border-0 payment-card">
                        <div class="card-body p-0">
                            <!-- Responsive Iframe Container -->
                            <div class="payment-frame-container">
                                <iframe 
                                    src="{{ $iframeUrl }}" 
                                    class="payment-iframe" 
                                    allow="payment"
                                    id="payment-iframe"
                                    title="Secure Payment">
                                </iframe>
                            </div>
                        </div>
                    </div>
                    
                    <div class="text-center mt-4">
                        <a href="{{ route('bookings.index') }}" class="btn btn-outline-secondary btn-sm-mobile">
                            <i class="fas fa-arrow-left me-2"></i> Cancel & Return
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection

@push('styles')
<style>
    .checkout-hero {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 60px 0;
    }
    
    .payment-frame-container {
        position: relative;
        width: 100%;
        height: 800px;
        min-height: 80vh;
        overflow: hidden;
        border-radius: 8px;
        background: #f8f9fa;
    }
    
    .payment-iframe {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        border: 0;
    }

    /* Mobile Improvements */
    @media (max-width: 768px) {
        .checkout-hero {
            padding: 40px 0;
        }
        
        .checkout-hero h1 {
            font-size: 2rem;
        }
        
        .checkout-hero p {
            font-size: 1rem;
        }
        
        .payment-section {
            padding-top: 2rem;
            padding-bottom: 2rem;
        }
        
        /* Maximize screen real estate on mobile */
        .payment-frame-container {
            height: 90vh; /* Taller on mobile to fit scroll content */
            border-radius: 0;
        }
        
        .payment-card {
            box-shadow: none !important;
            background: transparent;
        }
        
        .btn-sm-mobile {
            width: 100%;
            padding: 12px;
        }
    }
</style>
@endpush
