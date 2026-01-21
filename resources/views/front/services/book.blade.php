@extends('layouts.landing')

@push('styles')
<style>
    /* Booking Page Styles */
    .booking-hero {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 80px 0 100px;
        position: relative;
    }

    .booking-container {
        max-width: 900px;
        margin: -60px auto 60px;
        position: relative;
        z-index: 10;
    }

    .booking-card {
        background: white;
        border-radius: 20px;
        box-shadow: 0 20px 60px rgba(0,0,0,0.15);
        overflow: hidden;
    }

    .service-summary {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 30px;
    }

    .service-summary h2 {
        font-size: 28px;
        font-weight: 800;
        margin-bottom: 10px;
    }

    .service-summary .price {
        font-size: 36px;
        font-weight: 800;
        margin-top: 15px;
    }

    .booking-form {
        padding: 40px;
    }

    .form-group {
        margin-bottom: 25px;
    }

    .form-label {
        display: block;
        font-weight: 700;
        color: #2d3748;
        margin-bottom: 8px;
        font-size: 15px;
    }

    .form-label .required {
        color: #e53e3e;
        margin-left: 4px;
    }

    .form-control-modern {
        width: 100%;
        padding: 14px 18px;
        border: 2px solid #e2e8f0;
        border-radius: 12px;
        font-size: 15px;
        transition: all 0.3s ease;
        font-family: inherit;
    }

    .form-control-modern:focus {
        outline: none;
        border-color: #667eea;
        box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
    }

    .form-control-modern:disabled {
        background: #f7fafc;
        cursor: not-allowed;
    }

    textarea.form-control-modern {
        min-height: 120px;
        resize: vertical;
    }

    .form-help {
        font-size: 13px;
        color: #718096;
        margin-top: 6px;
    }

    .checkbox-wrapper {
        display: flex;
        align-items: flex-start;
        gap: 12px;
        padding: 16px;
        background: #f7fafc;
        border-radius: 12px;
        margin-bottom: 25px;
    }

    .checkbox-wrapper input[type="checkbox"] {
        width: 20px;
        height: 20px;
        margin-top: 2px;
        cursor: pointer;
    }

    .checkbox-wrapper label {
        flex: 1;
        font-size: 14px;
        color: #4a5568;
        cursor: pointer;
        margin: 0;
    }

    .checkbox-wrapper label a {
        color: #667eea;
        text-decoration: underline;
    }

    .btn-submit {
        width: 100%;
        padding: 16px 32px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        border: none;
        border-radius: 12px;
        font-weight: 700;
        font-size: 16px;
        cursor: pointer;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
    }

    .btn-submit:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
    }

    .btn-submit:disabled {
        opacity: 0.6;
        cursor: not-allowed;
        transform: none;
    }

    .btn-cancel {
        width: 100%;
        padding: 16px 32px;
        background: white;
        color: #667eea;
        border: 2px solid #667eea;
        border-radius: 12px;
        font-weight: 700;
        font-size: 16px;
        cursor: pointer;
        transition: all 0.3s ease;
        margin-top: 12px;
        text-decoration: none;
        display: inline-block;
        text-align: center;
    }

    .btn-cancel:hover {
        background: #f7fafc;
        text-decoration: none;
    }

    .alert {
        padding: 16px 20px;
        border-radius: 12px;
        margin-bottom: 25px;
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .alert-info {
        background: rgba(66, 153, 225, 0.1);
        border: 2px solid rgba(66, 153, 225, 0.3);
        color: #2c5282;
    }

    .alert-error {
        background: rgba(229, 62, 62, 0.1);
        border: 2px solid rgba(229, 62, 62, 0.3);
        color: #742a2a;
    }

    @media (max-width: 768px) {
        .booking-hero {
            padding: 60px 0 80px;
        }

        .booking-container {
            margin: -40px 20px 40px;
        }

        .booking-form {
            padding: 30px 20px;
        }

        .service-summary {
            padding: 25px 20px;
        }

        .service-summary h2 {
            font-size: 24px;
        }

        .service-summary .price {
            font-size: 28px;
        }
    }
</style>
@endpush

@section('content')

<!-- Hero Section -->
<section class="booking-hero">
    <div class="container text-center">
        <h1>Book Your Service</h1>
        <p>Complete the form below to book your service</p>
    </div>
</section>

<!-- Booking Form -->
<div class="booking-container">
    <div class="booking-card">
        <!-- Service Summary -->
        <div class="service-summary">
            <h2>{{ $product->name }}</h2>
            <p>{{ Str::limit($product->description, 150) }}</p>
            <div class="price">TZS {{ number_format($product->price, 0) }}</div>
        </div>

        <!-- Booking Form -->
        <div class="booking-form">
            @if(session('error'))
                <div class="alert alert-error">
                    <i class="fas fa-exclamation-circle"></i>
                    <span>{{ session('error') }}</span>
                </div>
            @endif

            @if($errors->any())
                <div class="alert alert-error">
                    <i class="fas fa-exclamation-circle"></i>
                    <div>
                        <strong>Please fix the following errors:</strong>
                        <ul style="margin: 8px 0 0 0; padding-left: 20px;">
                            @foreach($errors->all() as $error)
                                <li>{{ $error }}</li>
                            @endforeach
                        </ul>
                    </div>
                </div>
            @endif

            <div class="alert alert-info">
                <i class="fas fa-info-circle"></i>
                <span>You will be redirected to payment after submitting this form.</span>
            </div>

            <form action="{{ route('bookings.store') }}" method="POST" id="booking-form">
                @csrf

                <input type="hidden" name="product_id" value="{{ $product->id }}">

                <!-- Booking Date -->
                <div class="form-group">
                    <label class="form-label">
                        Booking Date
                        <span class="required">*</span>
                    </label>
                    <input 
                        type="date" 
                        name="booking_date" 
                        class="form-control-modern" 
                        value="{{ old('booking_date') }}"
                        min="{{ date('Y-m-d') }}"
                        required
                    >
                    <div class="form-help">Select the date you want to book this service</div>
                </div>

                <!-- Booking Time -->
                <div class="form-group">
                    <label class="form-label">
                        Preferred Time (Optional)
                    </label>
                    <input 
                        type="time" 
                        name="booking_time" 
                        class="form-control-modern" 
                        value="{{ old('booking_time') }}"
                    >
                    <div class="form-help">Select your preferred time if applicable</div>
                </div>

                <!-- Customer Notes -->
                <div class="form-group">
                    <label class="form-label">
                        Additional Notes (Optional)
                    </label>
                    <textarea 
                        name="customer_notes" 
                        class="form-control-modern" 
                        placeholder="Any special requirements or additional information..."
                        maxlength="1000"
                    >{{ old('customer_notes') }}</textarea>
                    <div class="form-help">Maximum 1000 characters</div>
                </div>

                <!-- Terms and Conditions -->
                <div class="checkbox-wrapper">
                    <input 
                        type="checkbox" 
                        name="terms_accepted" 
                        id="terms_accepted" 
                        value="1"
                        required
                    >
                    <label for="terms_accepted">
                        I agree to the <a href="#" target="_blank">Terms and Conditions</a> and understand that payment is required to confirm this booking.
                    </label>
                </div>

                <!-- Submit Button -->
                <button type="submit" class="btn-submit" id="submit-btn">
                    <i class="fas fa-arrow-right"></i>
                    <span>Proceed to Payment</span>
                </button>

                <!-- Cancel Button -->
                <a href="{{ route('public.services') }}" class="btn-cancel">
                    <i class="fas fa-times"></i>
                    Cancel
                </a>
            </form>
        </div>
    </div>
</div>

@endsection

@push('scripts')
<script>
    // Form validation
    document.getElementById('booking-form').addEventListener('submit', function(e) {
        const termsAccepted = document.getElementById('terms_accepted').checked;
        
        if (!termsAccepted) {
            e.preventDefault();
            alert('Please accept the terms and conditions to proceed.');
            return false;
        }

        // Disable submit button to prevent double submission
        const submitBtn = document.getElementById('submit-btn');
        submitBtn.disabled = true;
        submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> <span>Processing...</span>';
    });

    // Set minimum date to today
    const dateInput = document.querySelector('input[name="booking_date"]');
    if (dateInput) {
        const today = new Date().toISOString().split('T')[0];
        dateInput.setAttribute('min', today);
    }
</script>
@endpush
