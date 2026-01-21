{{-- Pesapal Payment Modal - Mobile First Responsive Design --}}
@php
    $invoice = $invoice ?? null;
    $amountDue = $invoice ? $invoice->amountDue() : 0;
    $currency = $invoice ? $invoice->currency : null;
    $companyName = company()->company_name ?? 'Company';
@endphp

<link rel="stylesheet" href="{{ asset('css/pesapal-custom.css') }}">

<div class="pesapal-payment-container">
    {{-- Payment Header --}}
    <div class="pesapal-payment-header">
        <h3>Secure Payment with Pesapal</h3>
        <p>Complete your payment securely through Pesapal</p>
    </div>

    {{-- Amount Display --}}
    <div class="pesapal-amount-display">
        <div class="pesapal-amount-label">Amount Due</div>
        <div class="pesapal-amount-value">
            @if($currency)
                {{ $currency->currency_symbol }}{{ number_format($amountDue, 2) }}
                <span class="pesapal-amount-currency">{{ $currency->currency_code }}</span>
            @else
                {{ currency_format($amountDue, null, false) }}
            @endif
        </div>
    </div>

    {{-- Payment Button --}}
    <button type="button" class="pesapal-pay-button" id="pesapalPaymentButton" 
            data-invoice-id="{{ $invoice->id ?? '' }}">
        <i class="fa fa-lock"></i>
        <span>Pay Securely with Pesapal</span>
    </button>

    {{-- Payment Info Cards --}}
    <div class="pesapal-info-cards">
        <div class="pesapal-info-card">
            <div class="pesapal-info-icon">
                <i class="fa fa-shield-alt"></i>
            </div>
            <div class="pesapal-info-content">
                <h4>Secure Payment</h4>
                <p>256-bit SSL encryption</p>
            </div>
        </div>

        <div class="pesapal-info-card">
            <div class="pesapal-info-icon">
                <i class="fa fa-credit-card"></i>
            </div>
            <div class="pesapal-info-content">
                <h4>Multiple Options</h4>
                <p>Card, M-Pesa & more</p>
            </div>
        </div>

        <div class="pesapal-info-card">
            <div class="pesapal-info-icon">
                <i class="fa fa-bolt"></i>
            </div>
            <div class="pesapal-info-content">
                <h4>Instant Processing</h4>
                <p>Real-time confirmation</p>
            </div>
        </div>
    </div>

    {{-- Security Badge --}}
    <div class="pesapal-security-badge">
        <p>
            <i class="fa fa-check-circle"></i>
            <span>Powered by Pesapal - PCI DSS Compliant</span>
        </p>
    </div>
</div>

{{-- Loading Overlay --}}
<div class="pesapal-loading-overlay" id="pesapalLoadingOverlay">
    <div class="pesapal-loading-content">
        <div class="pesapal-spinner"></div>
        <h3>Redirecting to Pesapal...</h3>
        <p>Please wait while we securely process your payment</p>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    const payButton = document.getElementById('pesapalPaymentButton');
    const loadingOverlay = document.getElementById('pesapalLoadingOverlay');
    
    if (payButton) {
        payButton.addEventListener('click', function() {
            const invoiceId = this.getAttribute('data-invoice-id');
            
            if (!invoiceId) {
                showPesapalMessage('error', 'Invalid Invoice', 'Please refresh the page and try again.');
                return;
            }
            
            // Show loading state
            payButton.classList.add('loading');
            payButton.innerHTML = '<i class="fa fa-spinner fa-spin"></i><span>Processing...</span>';
            
            // Make AJAX request
            const url = "{{ route('pesapal.pay', ':id') }}".replace(':id', invoiceId);
            
            $.easyAjax({
                url: url,
                type: "POST",
                data: {
                    '_token': '{{ csrf_token() }}'
                },
                blockUI: false,
                success: function(response) {
                    if (response.status === 'success' && response.redirectUrl) {
                        // Show loading overlay
                        loadingOverlay.classList.add('active');
                        
                        // Redirect after brief delay for UX
                        setTimeout(function() {
                            window.location.href = response.redirectUrl;
                        }, 800);
                    } else {
                        resetPayButton();
                        showPesapalMessage('error', 'Payment Failed', response.message || 'Unable to process payment. Please try again.');
                    }
                },
                error: function(xhr) {
                    resetPayButton();
                    const errorMsg = xhr.responseJSON?.message || 'An error occurred. Please try again.';
                    showPesapalMessage('error', 'Error', errorMsg);
                }
            });
        });
    }
    
    function resetPayButton() {
        if (payButton) {
            payButton.classList.remove('loading');
            payButton.innerHTML = '<i class="fa fa-lock"></i><span>Pay Securely with Pesapal</span>';
        }
        loadingOverlay.classList.remove('active');
    }
    
    function showPesapalMessage(type, title, message) {
        const messageHtml = `
            <div class="pesapal-message ${type}">
                <i class="fa fa-${type === 'success' ? 'check-circle' : type === 'error' ? 'exclamation-circle' : 'info-circle'}"></i>
                <div class="pesapal-message-content">
                    <h4>${title}</h4>
                    <p>${message}</p>
                </div>
            </div>
        `;
        
        const container = document.querySelector('.pesapal-payment-container');
        if (container) {
            const existingMessage = container.querySelector('.pesapal-message');
            if (existingMessage) {
                existingMessage.remove();
            }
            container.insertAdjacentHTML('afterbegin', messageHtml);
            
            // Auto-remove after 5 seconds
            setTimeout(function() {
                const msg = container.querySelector('.pesapal-message');
                if (msg) {
                    msg.style.animation = 'fadeOut 0.3s ease';
                    setTimeout(() => msg.remove(), 300);
                }
            }, 5000);
        }
    }
});
</script>

<style>
@keyframes fadeOut {
    from {
        opacity: 1;
        transform: translateY(0);
    }
    to {
        opacity: 0;
        transform: translateY(-10px);
    }
}
</style>
