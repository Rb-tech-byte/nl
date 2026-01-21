// Pesapal Payment Handler
$('body').on('click', '#pesapalPaymentButton', function() {
    const invoiceId = $(this).data('invoice-id');
    const url = "{{ route('pesapal.pay', ':id') }}";
    const finalUrl = url.replace(':id', invoiceId);

    $.easyAjax({
        url: finalUrl,
        type: "POST",
        data: {
            '_token': '{{ csrf_token() }}'
        },
        blockUI: true,
        success: function(response) {
            if (response.status === 'success' && response.redirectUrl) {
                window.location.href = response.redirectUrl;
            }
        }
    });
});
