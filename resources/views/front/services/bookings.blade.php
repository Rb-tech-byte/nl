@extends('layouts.landing')

@push('styles')
<style>
    .bookings-hero {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 80px 0;
    }

    .bookings-container {
        max-width: 1200px;
        margin: 0 auto;
        padding: 60px 20px;
    }

    .bookings-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 40px;
    }

    .bookings-header h2 {
        font-size: 32px;
        font-weight: 800;
        color: #2d3748;
    }

    .btn-new-booking {
        padding: 12px 24px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        border: none;
        border-radius: 12px;
        font-weight: 700;
        text-decoration: none;
        transition: all 0.3s ease;
    }

    .btn-new-booking:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
        color: white;
        text-decoration: none;
    }

    .booking-card {
        background: white;
        border-radius: 16px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        padding: 30px;
        margin-bottom: 20px;
        transition: all 0.3s ease;
    }

    .booking-card:hover {
        box-shadow: 0 8px 24px rgba(0,0,0,0.12);
    }

    .booking-header {
        display: flex;
        justify-content: space-between;
        align-items: start;
        margin-bottom: 20px;
        padding-bottom: 20px;
        border-bottom: 2px solid #e2e8f0;
    }

    .booking-title {
        font-size: 24px;
        font-weight: 700;
        color: #2d3748;
        margin-bottom: 8px;
    }

    .booking-reference {
        font-size: 14px;
        color: #718096;
        font-weight: 600;
    }

    .booking-status {
        display: inline-block;
        padding: 8px 16px;
        border-radius: 20px;
        font-size: 13px;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .status-pending {
        background: rgba(246, 173, 85, 0.1);
        color: #dd6b20;
    }

    .status-confirmed {
        background: rgba(72, 187, 120, 0.1);
        color: #38a169;
    }

    .status-completed {
        background: rgba(66, 153, 225, 0.1);
        color: #2c5282;
    }

    .status-cancelled {
        background: rgba(229, 62, 62, 0.1);
        color: #c53030;
    }

    .booking-details {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 20px;
        margin-bottom: 20px;
    }

    .detail-item {
        display: flex;
        flex-direction: column;
        gap: 6px;
    }

    .detail-label {
        font-size: 13px;
        color: #718096;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .detail-value {
        font-size: 16px;
        color: #2d3748;
        font-weight: 700;
    }

    .payment-badge {
        display: inline-block;
        padding: 4px 12px;
        border-radius: 12px;
        font-size: 12px;
        font-weight: 700;
    }

    .payment-paid {
        background: rgba(72, 187, 120, 0.1);
        color: #38a169;
    }

    .payment-pending {
        background: rgba(246, 173, 85, 0.1);
        color: #dd6b20;
    }

    .payment-failed {
        background: rgba(229, 62, 62, 0.1);
        color: #c53030;
    }

    .booking-actions {
        display: flex;
        gap: 12px;
        margin-top: 20px;
        padding-top: 20px;
        border-top: 1px solid #e2e8f0;
    }

    .btn-action {
        padding: 10px 20px;
        border-radius: 10px;
        font-weight: 600;
        font-size: 14px;
        text-decoration: none;
        transition: all 0.3s ease;
        display: inline-flex;
        align-items: center;
        gap: 8px;
    }

    .btn-view {
        background: #667eea;
        color: white;
        border: none;
    }

    .btn-view:hover {
        background: #5568d3;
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
        margin-bottom: 30px;
    }

    @media (max-width: 768px) {
        .bookings-header {
            flex-direction: column;
            align-items: flex-start;
            gap: 20px;
        }

        .booking-header {
            flex-direction: column;
            gap: 16px;
        }

        .booking-details {
            grid-template-columns: 1fr;
        }

        .booking-actions {
            flex-direction: column;
        }
    }
</style>
@endpush

@section('content')

<!-- Hero Section -->
<section class="bookings-hero">
    <div class="container text-center">
        <h1>My Bookings</h1>
        <p>View and manage all your service bookings</p>
    </div>
</section>

<!-- Bookings List -->
<div class="bookings-container">
    <div class="bookings-header">
        <h2>All Bookings ({{ $bookings->total() }})</h2>
        <a href="{{ route('public.services') }}" class="btn-new-booking">
            <i class="fas fa-plus"></i> New Booking
        </a>
    </div>

    @if($bookings->count() > 0)
        @foreach($bookings as $booking)
            <div class="booking-card">
                <div class="booking-header">
                    <div>
                        <h3 class="booking-title">{{ $booking->product->name }}</h3>
                        <p class="booking-reference">
                            <i class="fas fa-hashtag"></i> {{ $booking->booking_reference }}
                        </p>
                    </div>
                    <span class="booking-status status-{{ $booking->status }}">
                        {{ ucfirst($booking->status) }}
                    </span>
                </div>

                <div class="booking-details">
                    <div class="detail-item">
                        <span class="detail-label">Booking Date</span>
                        <span class="detail-value">
                            <i class="fas fa-calendar"></i>
                            {{ $booking->booking_date->format('M d, Y') }}
                        </span>
                    </div>

                    @if($booking->booking_time)
                    <div class="detail-item">
                        <span class="detail-label">Time</span>
                        <span class="detail-value">
                            <i class="fas fa-clock"></i>
                            {{ $booking->booking_time->format('H:i A') }}
                        </span>
                    </div>
                    @endif

                    <div class="detail-item">
                        <span class="detail-label">Amount</span>
                        <span class="detail-value">
                            TZS {{ number_format($booking->total_amount, 0) }}
                        </span>
                    </div>

                    <div class="detail-item">
                        <span class="detail-label">Payment Status</span>
                        <span class="detail-value">
                            <span class="payment-badge payment-{{ $booking->payment_status }}">
                                {{ ucfirst($booking->payment_status) }}
                            </span>
                        </span>
                    </div>

                    <div class="detail-item">
                        <span class="detail-label">Payment Method</span>
                        <span class="detail-value">
                            @if($booking->payment_method)
                                <i class="fas fa-{{ $booking->payment_method === 'pesapal' ? 'credit-card' : 'university' }}"></i>
                                {{ ucfirst($booking->payment_method) }}
                            @else
                                <span style="color: #cbd5e0;">Not selected</span>
                            @endif
                        </span>
                    </div>

                    <div class="detail-item">
                        <span class="detail-label">Created</span>
                        <span class="detail-value">
                            {{ $booking->created_at->format('M d, Y') }}
                        </span>
                    </div>
                </div>

                @if($booking->customer_notes)
                <div style="margin-top: 16px; padding: 16px; background: #f7fafc; border-radius: 12px;">
                    <strong style="color: #4a5568; font-size: 13px;">Notes:</strong>
                    <p style="margin: 8px 0 0 0; color: #2d3748;">{{ $booking->customer_notes }}</p>
                </div>
                @endif

                <div class="booking-actions">
                    @if($booking->payment_status === 'pending' && $booking->status === 'pending')
                        <a href="{{ route('checkout', $booking->id) }}" class="btn-action btn-view">
                            <i class="fas fa-credit-card"></i>
                            Complete Payment
                        </a>
                    @endif
                    
                    @if($booking->payment_status === 'paid')
                        <a href="{{ route('payment.success', $booking->id) }}" class="btn-action btn-view">
                            <i class="fas fa-eye"></i>
                            View Details
                        </a>
                    @endif
                </div>
            </div>
        @endforeach

        <!-- Pagination -->
        <div style="margin-top: 40px;">
            {{ $bookings->links() }}
        </div>
    @else
        <div class="empty-state">
            <i class="fas fa-calendar-times"></i>
            <h3>No Bookings Yet</h3>
            <p>You haven't made any bookings. Start by browsing our services!</p>
            <a href="{{ route('public.services') }}" class="btn-new-booking">
                <i class="fas fa-search"></i> Browse Services
            </a>
        </div>
    @endif
</div>

@endsection
