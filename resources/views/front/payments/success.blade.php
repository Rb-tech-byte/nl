@extends('layouts.landing')

@push('styles')
<style>
    .success-container {
        min-height: 80vh;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 60px 20px;
    }

    .success-card {
        max-width: 700px;
        width: 100%;
        background: white;
        border-radius: 20px;
        box-shadow: 0 20px 60px rgba(0,0,0,0.15);
        padding: 60px 40px;
        text-align: center;
    }

    .success-icon {
        width: 100px;
        height: 100px;
        background: linear-gradient(135deg, #48bb78, #38a169);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 30px;
        animation: scaleIn 0.5s ease-out;
    }

    .success-icon i {
        font-size: 50px;
        color: white;
    }

    .pending-icon {
        background: linear-gradient(135deg, #f6ad55, #ed8936);
    }

    @keyframes scaleIn {
        from {
            transform: scale(0);
        }
        to {
            transform: scale(1);
        }
    }

    .success-title {
        font-size: 32px;
        font-weight: 800;
        color: #2d3748;
        margin-bottom: 16px;
    }

    .success-message {
        font-size: 18px;
        color: #718096;
        margin-bottom: 40px;
        line-height: 1.6;
    }

    .booking-details {
        background: #f7fafc;
        border-radius: 16px;
        padding: 30px;
        margin-bottom: 30px;
        text-align: left;
    }

    .detail-row {
        display: flex;
        justify-content: space-between;
        padding: 12px 0;
        border-bottom: 1px solid #e2e8f0;
    }

    .detail-row:last-child {
        border-bottom: none;
    }

    .detail-label {
        font-weight: 600;
        color: #4a5568;
    }

    .detail-value {
        color: #2d3748;
        font-weight: 700;
        text-align: right;
    }

    .status-badge {
        display: inline-block;
        padding: 6px 16px;
        border-radius: 20px;
        font-size: 13px;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .status-paid {
        background: rgba(72, 187, 120, 0.1);
        color: #38a169;
    }

    .status-pending {
        background: rgba(246, 173, 85, 0.1);
        color: #dd6b20;
    }

    .action-buttons {
        display: flex;
        gap: 16px;
        margin-top: 30px;
    }

    .btn-action {
        flex: 1;
        padding: 16px 32px;
        border-radius: 12px;
        font-weight: 700;
        font-size: 16px;
        cursor: pointer;
        transition: all 0.3s ease;
        text-decoration: none;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
    }

    .btn-primary-action {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        border: none;
    }

    .btn-primary-action:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
        color: white;
        text-decoration: none;
    }

    .btn-secondary-action {
        background: white;
        color: #667eea;
        border: 2px solid #667eea;
    }

    .btn-secondary-action:hover {
        background: #f7fafc;
        text-decoration: none;
    }

    .info-box {
        background: rgba(66, 153, 225, 0.1);
        border: 2px solid rgba(66, 153, 225, 0.3);
        border-radius: 12px;
        padding: 20px;
        margin-top: 30px;
        text-align: left;
    }

    .info-box h4 {
        color: #2c5282;
        font-size: 16px;
        font-weight: 700;
        margin-bottom: 12px;
    }

    .info-box p {
        color: #2c5282;
        font-size: 14px;
        margin: 0;
        line-height: 1.6;
    }

    @media (max-width: 768px) {
        .success-card {
            padding: 40px 30px;
        }

        .success-title {
            font-size: 26px;
        }

        .success-message {
            font-size: 16px;
        }

        .action-buttons {
            flex-direction: column;
        }
    }
</style>
@endpush

@section('content')

<div class="success-container">
    <div class="success-card">
        @if($booking->isPaid())
            <!-- Success Icon -->
            <div class="success-icon">
                <i class="fas fa-check"></i>
            </div>

            <h1 class="success-title">Payment Successful!</h1>
            <p class="success-message">
                Your booking has been confirmed. We've sent a confirmation email to {{ $booking->user->email }}.
            </p>
        @else
            <!-- Pending Icon -->
            <div class="success-icon pending-icon">
                <i class="fas fa-clock"></i>
            </div>

            <h1 class="success-title">Payment Pending</h1>
            <p class="success-message">
                We've received your payment proof and it's under verification. You'll receive a confirmation email once verified.
            </p>
        @endif

        <!-- Booking Details -->
        <div class="booking-details">
            <div class="detail-row">
                <span class="detail-label">Booking Reference:</span>
                <span class="detail-value">{{ $booking->booking_reference }}</span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Service:</span>
                <span class="detail-value">{{ $booking->product->name }}</span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Booking Date:</span>
                <span class="detail-value">{{ $booking->booking_date->format('M d, Y') }}</span>
            </div>

            @if($booking->booking_time)
            <div class="detail-row">
                <span class="detail-label">Time:</span>
                <span class="detail-value">{{ $booking->booking_time->format('H:i A') }}</span>
            </div>
            @endif

            <div class="detail-row">
                <span class="detail-label">Amount Paid:</span>
                <span class="detail-value">TZS {{ number_format($booking->total_amount, 0) }}</span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Payment Status:</span>
                <span class="detail-value">
                    <span class="status-badge status-{{ $booking->payment_status }}">
                        {{ ucfirst($booking->payment_status) }}
                    </span>
                </span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Payment Method:</span>
                <span class="detail-value">{{ ucfirst($booking->payment_method) }}</span>
            </div>
        </div>

        <!-- Action Buttons -->
        <div class="action-buttons">
            <a href="{{ route('public.services') }}" class="btn-action btn-secondary-action">
                <i class="fas fa-arrow-left"></i>
                <span>Back to Services</span>
            </a>
            <a href="{{ route('dashboard') }}" class="btn-action btn-primary-action">
                <i class="fas fa-tachometer-alt"></i>
                <span>Go to Dashboard</span>
            </a>
        </div>

        <!-- Info Box -->
        @if(!$booking->isPaid())
        <div class="info-box">
            <h4><i class="fas fa-info-circle"></i> What's Next?</h4>
            <p>
                Our team will verify your payment within 24 hours. Once verified, you'll receive a confirmation email and your booking status will be updated to "Confirmed". You can check your booking status in your dashboard.
            </p>
        </div>
        @else
        <div class="info-box">
            <h4><i class="fas fa-info-circle"></i> What's Next?</h4>
            <p>
                We'll contact you shortly with further details about your booking. If you have any questions, please don't hesitate to contact our support team.
            </p>
        </div>
        @endif
    </div>
</div>

@endsection
