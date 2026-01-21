@extends('layouts.app')

@push('styles')
<link rel="stylesheet" href="{{ asset('css/pesapal-custom.css') }}">
<style>
.pesapal-success-container {
    min-height: 60vh;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
}

.pesapal-success-card {
    background: linear-gradient(135deg, var(--pesapal-primary) 0%, var(--pesapal-secondary) 100%);
    border-radius: 20px;
    padding: 40px;
    max-width: 600px;
    width: 100%;
    text-align: center;
    box-shadow: 0 20px 60px rgba(102, 126, 234, 0.3);
    animation: slideUp 0.5s ease;
}

.pesapal-success-icon {
    width: 80px;
    height: 80px;
    background: #ffffff;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0 auto 24px;
    animation: scaleIn 0.5s ease 0.2s both;
}

.pesapal-success-icon i {
    font-size: 40px;
    color: var(--pesapal-success);
}

.pesapal-success-title {
    color: #ffffff;
    font-size: clamp(24px, 5vw, 32px);
    font-weight: 700;
    margin-bottom: 12px;
}

.pesapal-success-message {
    color: rgba(255,255,255,0.9);
    font-size: clamp(14px, 2.5vw, 16px);
    margin-bottom: 32px;
    line-height: 1.6;
}

.pesapal-success-details {
    background: rgba(255,255,255,0.95);
    border-radius: 12px;
    padding: 24px;
    margin-bottom: 24px;
    text-align: left;
}

.pesapal-detail-row {
    display: flex;
    justify-content: space-between;
    padding: 12px 0;
    border-bottom: 1px solid var(--pesapal-border);
}

.pesapal-detail-row:last-child {
    border-bottom: none;
}

.pesapal-detail-label {
    color: var(--pesapal-text-light);
    font-size: 14px;
    font-weight: 500;
}

.pesapal-detail-value {
    color: var(--pesapal-dark);
    font-size: 14px;
    font-weight: 600;
}

.pesapal-success-actions {
    display: flex;
    flex-direction: column;
    gap: 12px;
}

.pesapal-btn {
    padding: 14px 28px;
    border-radius: 10px;
    font-size: 16px;
    font-weight: 600;
    text-decoration: none;
    transition: all 0.3s ease;
    display: inline-block;
}

.pesapal-btn-primary {
    background: #ffffff;
    color: var(--pesapal-primary);
}

.pesapal-btn-primary:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(0,0,0,0.2);
    color: var(--pesapal-primary);
}

.pesapal-btn-secondary {
    background: transparent;
    color: #ffffff;
    border: 2px solid rgba(255,255,255,0.5);
}

.pesapal-btn-secondary:hover {
    background: rgba(255,255,255,0.1);
    border-color: #ffffff;
    color: #ffffff;
}

@keyframes slideUp {
    from {
        transform: translateY(30px);
        opacity: 0;
    }
    to {
        transform: translateY(0);
        opacity: 1;
    }
}

@keyframes scaleIn {
    from {
        transform: scale(0);
    }
    to {
        transform: scale(1);
    }
}

@media (min-width: 576px) {
    .pesapal-success-actions {
        flex-direction: row;
        justify-content: center;
    }
}
</style>
@endpush

@section('content')
<div class="pesapal-success-container">
    <div class="pesapal-success-card">
        <div class="pesapal-success-icon">
            <i class="fa fa-check-circle"></i>
        </div>
        
        <h1 class="pesapal-success-title">Payment Successful!</h1>
        <p class="pesapal-success-message">
            Thank you for your payment. Your transaction has been processed successfully.
        </p>
        
        @if(isset($invoice))
        <div class="pesapal-success-details">
            <div class="pesapal-detail-row">
                <span class="pesapal-detail-label">Invoice Number</span>
                <span class="pesapal-detail-value">#{{ $invoice->invoice_number }}</span>
            </div>
            <div class="pesapal-detail-row">
                <span class="pesapal-detail-label">Amount Paid</span>
                <span class="pesapal-detail-value">{{ currency_format($invoice->total, $invoice->currency_id) }}</span>
            </div>
            <div class="pesapal-detail-row">
                <span class="pesapal-detail-label">Payment Date</span>
                <span class="pesapal-detail-value">{{ now()->format('d M Y, h:i A') }}</span>
            </div>
            <div class="pesapal-detail-row">
                <span class="pesapal-detail-label">Payment Method</span>
                <span class="pesapal-detail-value">Pesapal</span>
            </div>
        </div>
        @endif
        
        <div class="pesapal-success-actions">
            @if(isset($invoice))
            <a href="{{ route('invoices.show', $invoice->id) }}" class="pesapal-btn pesapal-btn-primary">
                <i class="fa fa-file-invoice mr-2"></i>View Invoice
            </a>
            @endif
            <a href="{{ route('dashboard') }}" class="pesapal-btn pesapal-btn-secondary">
                <i class="fa fa-home mr-2"></i>Go to Dashboard
            </a>
        </div>
    </div>
</div>
@endsection
