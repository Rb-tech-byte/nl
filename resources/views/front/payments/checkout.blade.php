@extends('layouts.landing')

@push('styles')
<style>
    /* Checkout Page Styles */
    .checkout-hero {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 80px 0 100px;
    }

    .checkout-container {
        max-width: 1000px;
        margin: -60px auto 60px;
        position: relative;
        z-index: 10;
    }

    .checkout-grid {
        display: grid;
        grid-template-columns: 1fr 400px;
        gap: 30px;
    }

    .payment-methods {
        background: white;
        border-radius: 20px;
        box-shadow: 0 20px 60px rgba(0,0,0,0.15);
        padding: 40px;
    }

    .order-summary {
        background: white;
        border-radius: 20px;
        box-shadow: 0 20px 60px rgba(0,0,0,0.15);
        padding: 30px;
        height: fit-content;
        position: sticky;
        top: 100px;
    }

    .payment-tabs {
        display: flex;
        gap: 12px;
        margin-bottom: 30px;
        border-bottom: 2px solid #e2e8f0;
    }

    .payment-tab {
        flex: 1;
        padding: 16px 24px;
        background: transparent;
        border: none;
        border-bottom: 3px solid transparent;
        cursor: pointer;
        font-weight: 700;
        color: #718096;
        transition: all 0.3s ease;
        font-size: 15px;
    }

    .payment-tab.active {
        color: #667eea;
        border-bottom-color: #667eea;
    }

    .payment-tab:hover {
        color: #667eea;
    }

    .payment-content {
        display: none;
    }

    .payment-content.active {
        display: block;
    }

    .payment-info {
        background: #f7fafc;
        padding: 20px;
        border-radius: 12px;
        margin-bottom: 25px;
    }

    .payment-info h4 {
        font-size: 16px;
        font-weight: 700;
        color: #2d3748;
        margin-bottom: 12px;
    }

    .payment-info p {
        color: #4a5568;
        font-size: 14px;
        line-height: 1.6;
        margin: 0;
    }

    .payment-details {
        background: white;
        border: 2px solid #e2e8f0;
        border-radius: 12px;
        padding: 20px;
        margin-bottom: 20px;
    }

    .payment-details .detail-row {
        display: flex;
        justify-content: space-between;
        padding: 12px 0;
        border-bottom: 1px solid #e2e8f0;
    }

    .payment-details .detail-row:last-child {
        border-bottom: none;
    }

    .payment-details .detail-label {
        font-weight: 600;
        color: #4a5568;
    }

    .payment-details .detail-value {
        color: #2d3748;
        font-weight: 700;
    }

    .file-upload {
        border: 2px dashed #cbd5e0;
        border-radius: 12px;
        padding: 30px;
        text-align: center;
        cursor: pointer;
        transition: all 0.3s ease;
        margin-bottom: 20px;
    }

    .file-upload:hover {
        border-color: #667eea;
        background: #f7fafc;
    }

    .file-upload input[type="file"] {
        display: none;
    }

    .file-upload-label {
        cursor: pointer;
    }

    .file-upload-icon {
        font-size: 48px;
        color: #cbd5e0;
        margin-bottom: 12px;
    }

    .file-upload-text {
        color: #4a5568;
        font-size: 14px;
    }

    .file-preview {
        margin-top: 12px;
        color: #667eea;
        font-weight: 600;
    }

    .summary-item {
        display: flex;
        justify-content: space-between;
        padding: 12px 0;
        border-bottom: 1px solid #e2e8f0;
    }

    .summary-item:last-child {
        border-bottom: none;
        padding-top: 16px;
        margin-top: 8px;
        border-top: 2px solid #e2e8f0;
    }

    .summary-label {
        color: #4a5568;
        font-weight: 600;
    }

    .summary-value {
        color: #2d3748;
        font-weight: 700;
    }

    .summary-total {
        font-size: 24px;
        color: #667eea;
    }

    .btn-pay {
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
        margin-top: 20px;
    }

    .btn-pay:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
    }

    @media (max-width: 768px) {
        .checkout-grid {
            grid-template-columns: 1fr;
        }

        .order-summary {
            position: static;
        }

        .checkout-container {
            margin: -40px 20px 40px;
        }
    }
</style>
@endpush

@section('content')

<!-- Hero Section -->
<section class="checkout-hero">
    <div class="container text-center">
        <h1>Complete Payment</h1>
        <p>Choose your payment method to confirm your booking</p>
    </div>
</section>

<!-- Checkout Content -->
<div class="checkout-container">
    @if (session('error'))
        <div class="alert alert-danger">
            <i class="fas fa-exclamation-circle"></i> {{ session('error') }}
            @if(config('app.debug'))
                <br><small>Debug: {{ session('error_detail') }}</small>
            @endif
        </div>
    @endif
    @if (session('success'))
        <div class="alert alert-success">
            <i class="fas fa-check-circle"></i> {{ session('success') }}
        </div>
    @endif
    
    <div class="checkout-grid">
        <!-- Payment Methods -->
        <div class="payment-methods">
            <h2 style="margin-bottom: 30px;">Payment Method</h2>

            <!-- Payment Tabs -->
            <div class="payment-tabs">
                <button class="payment-tab active" data-tab="pesapal">
                    <i class="fas fa-credit-card"></i> Online Payment
                </button>
                <button class="payment-tab" data-tab="offline">
                    <i class="fas fa-university"></i> Offline Payment
                </button>
            </div>

            <!-- Pesapal Payment -->
            <div class="payment-content active" id="pesapal-content">
                <div class="payment-info">
                    <h4><i class="fas fa-shield-alt"></i> Secure Online Payment</h4>
                    <p>Pay securely using your credit/debit card or mobile money. Your payment information is encrypted and secure.</p>
                </div>

                <form action="{{ route('payment.pesapal') }}" method="POST">
                    @csrf
                    @if($errors->any())
                        <div class="alert alert-danger">
                             <ul>
                                 @foreach ($errors->all() as $error)
                                     <li>{{ $error }}</li>
                                 @endforeach
                            </ul>
                        </div>
                    @endif
                    <input type="hidden" name="booking_id" value="{{ $booking->id }}">
                    
                    <div class="payment-info" style="background: rgba(102, 126, 234, 0.1); border: 2px solid rgba(102, 126, 234, 0.3);">
                        <p style="margin: 0; color: #2d3748;">
                            <i class="fas fa-check-circle" style="color: #48bb78;"></i>
                            <strong>Accepted Payment Methods:</strong><br>
                            • Credit/Debit Cards (Visa, Mastercard)<br>
                            • Mobile Money (M-Pesa, Airtel Money, Tigo Pesa)<br>
                            • Bank Transfers
                        </p>
                    </div>

                    <button type="submit" class="btn-pay">
                        <i class="fas fa-lock"></i> Pay Now
                    </button>
                </form>
            </div>

            <!-- Offline Payment -->
            <div class="payment-content" id="offline-content">
                <div class="payment-info">
                    <h4><i class="fas fa-info-circle"></i> Offline Payment Instructions</h4>
                    <p>Make payment to our bank account or mobile money and upload proof of payment for verification.</p>
                </div>

                <div class="payment-details">
                    <h4 style="margin-bottom: 16px;">Bank Transfer Details</h4>
                    <div class="detail-row">
                        <span class="detail-label">Bank Name:</span>
                        <span class="detail-value">{{ $offlinePayment['bank_name'] ?? 'N/A' }}</span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Account Number:</span>
                        <span class="detail-value">{{ $offlinePayment['account_number'] ?? 'N/A' }}</span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Account Name:</span>
                        <span class="detail-value">{{ $offlinePayment['account_name'] ?? 'N/A' }}</span>
                    </div>
                </div>

                <div class="payment-details">
                    <h4 style="margin-bottom: 16px;">Mobile Money Details</h4>
                    <div class="detail-row">
                        <span class="detail-label">Provider:</span>
                        <span class="detail-value">{{ $offlinePayment['mobile_money']['provider'] ?? 'N/A' }}</span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Number:</span>
                        <span class="detail-value">{{ $offlinePayment['mobile_money']['number'] ?? 'N/A' }}</span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Name:</span>
                        <span class="detail-value">{{ $offlinePayment['mobile_money']['name'] ?? 'N/A' }}</span>
                    </div>
                </div>

                <form action="{{ route('payment.offline') }}" method="POST" enctype="multipart/form-data" id="offline-form">
                    @csrf
                    <input type="hidden" name="booking_id" value="{{ $booking->id }}">

                    <div class="file-upload" onclick="document.getElementById('proof-upload').click()">
                        <input type="file" id="proof-upload" name="proof_of_payment" accept="image/*" required>
                        <label for="proof-upload" class="file-upload-label">
                            <div class="file-upload-icon">
                                <i class="fas fa-cloud-upload-alt"></i>
                            </div>
                            <div class="file-upload-text">
                                <strong>Click to upload proof of payment</strong><br>
                                <small>JPG, PNG or PDF (Max 2MB)</small>
                            </div>
                            <div class="file-preview" id="file-preview"></div>
                        </label>
                    </div>

                    <button type="submit" class="btn-pay">
                        <i class="fas fa-upload"></i> Submit Payment Proof
                    </button>
                </form>
            </div>
        </div>

        <!-- Order Summary -->
        <div class="order-summary">
            <h3 style="margin-bottom: 20px;">Order Summary</h3>

            <div class="summary-item">
                <span class="summary-label">Service:</span>
                <span class="summary-value">{{ $booking->product->name }}</span>
            </div>

            <div class="summary-item">
                <span class="summary-label">Booking Date:</span>
                <span class="summary-value">{{ $booking->booking_date->format('M d, Y') }}</span>
            </div>

            @if($booking->booking_time)
            <div class="summary-item">
                <span class="summary-label">Time:</span>
                <span class="summary-value">{{ $booking->booking_time->format('H:i') }}</span>
            </div>
            @endif

            <div class="summary-item">
                <span class="summary-label">Reference:</span>
                <span class="summary-value">{{ $booking->booking_reference }}</span>
            </div>

            <div class="summary-item">
                <span class="summary-label">Total Amount:</span>
                <span class="summary-value summary-total">TZS {{ number_format($booking->total_amount, 0) }}</span>
            </div>
        </div>
    </div>
</div>

@endsection

@push('scripts')
<script>
    // Tab switching
    document.querySelectorAll('.payment-tab').forEach(tab => {
        tab.addEventListener('click', function() {
            // Remove active class from all tabs
            document.querySelectorAll('.payment-tab').forEach(t => t.classList.remove('active'));
            document.querySelectorAll('.payment-content').forEach(c => c.classList.remove('active'));

            // Add active class to clicked tab
            this.classList.add('active');
            const tabName = this.dataset.tab;
            document.getElementById(tabName + '-content').classList.add('active');
        });
    });

    // File upload preview
    document.getElementById('proof-upload').addEventListener('change', function(e) {
        const file = e.target.files[0];
        if (file) {
            document.getElementById('file-preview').textContent = '✓ ' + file.name;
        }
    });
</script>
@endpush
