@php
$updateRoute = $credentials->id ? route('payment-gateway-settings.update', [$credentials->id]) : '';
if(!$updateRoute) {
    // Fallback if ID is null (should normally not happen due to controller fixes)
    $creds = \App\Models\PaymentGatewayCredentials::first();
    $updateRoute = route('payment-gateway-settings.update', [$creds->id]);
}
@endphp

<div class="col-lg-12 col-md-12 ntfcn-tab-content-left w-100 p-4">
    <div class="row">
        <div class="col-lg-12 mb-3">
            <x-forms.label class="mb-3 text-capitalize" fieldId="pesapal_status" :fieldLabel="__('Pesapal Payment Gateway')" fieldRequired="true">
            </x-forms.label>
            <x-forms.input-group>
                <x-forms.checkbox :fieldLabel="__('Enable Pesapal')" fieldName="pesapal_status" fieldId="pesapal_status" fieldValue="active"
                    :checked="$credentials->pesapal_status == 'active'" />
            </x-forms.input-group>
        </div>

        <div class="col-lg-6">
            <x-forms.label class="mt-3" fieldId="pesapal_mode" :fieldLabel="__('Pesapal Mode')" fieldRequired="true">
            </x-forms.label>
            <x-forms.input-group>
                <select class="form-control select-picker" name="pesapal_mode" id="pesapal_mode">
                    <option value="sandbox" @if($credentials->pesapal_mode == 'sandbox') selected @endif>Sandbox</option>
                    <option value="live" @if($credentials->pesapal_mode == 'live') selected @endif>Live</option>
                </select>
            </x-forms.input-group>
        </div>

        <div class="col-lg-6">
            <x-forms.text :fieldLabel="__('Consumer Key')" fieldName="pesapal_consumer_key" fieldId="pesapal_consumer_key"
                :fieldValue="$credentials->pesapal_consumer_key ?? ''" fieldRequired="true"
                :fieldPlaceholder="__('e.g., ngW+UEcnDhltUc5fxPfrCD987xMh3Lx8')">
            </x-forms.text>
        </div>

        <div class="col-lg-6">
            <x-forms.text :fieldLabel="__('Consumer Secret')" fieldName="pesapal_consumer_secret" fieldId="pesapal_consumer_secret"
                :fieldValue="$credentials->pesapal_consumer_secret ?? ''" fieldRequired="true"
                :fieldPlaceholder="__('e.g., q27RChYs5UkypdcNYKzuUw460Dg=')">
            </x-forms.text>
        </div>

        <div class="col-lg-6">
            <x-forms.text :fieldLabel="__('IPN ID')" fieldName="pesapal_ipn_id" fieldId="pesapal_ipn_id"
                :fieldValue="$credentials->pesapal_ipn_id ?? ''" fieldRequired="true"
                :fieldPlaceholder="__('e.g., 0fcb95d4-e429-433a-afbb-dad58d025052')">
            </x-forms.text>
        </div>

        <div class="col-lg-12 mt-4">
            <div class="alert alert-info">
                <h5><i class="fa fa-info-circle"></i> Webhook URL</h5>
                <p class="mb-2">Use this URL for IPN registration in your Pesapal dashboard:</p>
                <div class="input-group">
                    <input type="text" class="form-control" value="{{ $webhookRoute }}" readonly id="pesapal-webhook-url">
                    <div class="input-group-append">
                        <button class="btn btn-secondary btn-copy" type="button" data-clipboard-text="{{ $webhookRoute }}">
                            <i class="fa fa-copy"></i> Copy
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-lg-12 mt-3">
            <div class="alert alert-warning">
                <h6><i class="fa fa-exclamation-triangle"></i> Important Setup Instructions</h6>
                <ol class="mb-0">
                    <li>Log in to your Pesapal merchant dashboard</li>
                    <li>Navigate to IPN Settings</li>
                    <li>Register the webhook URL shown above</li>
                    <li>Copy the generated IPN ID and paste it in the field above</li>
                    <li>Enter your Consumer Key and Consumer Secret from Pesapal</li>
                    <li>Save the settings</li>
                </ol>
            </div>
        </div>
    </div>
</div>

<x-form-actions>
    <x-forms.button-primary id="save-pesapal-form" icon="check">@lang('app.save')</x-forms.button-primary>
    <x-forms.button-cancel :link="route('payment-gateway-settings.index')" class="border-0">@lang('app.cancel')</x-forms.button-cancel>
</x-form-actions>

<script>
    $('#save-pesapal-form').click(function() {
        const url = "{{ $updateRoute }}";

        $.easyAjax({
            url: url,
            container: '#editSettings',
            type: "POST",
            disableButton: true,
            blockUI: true,
            buttonSelector: "#save-pesapal-form",
            data: {
                '_method': 'PUT',
                '_token': '{{ csrf_token() }}',
                'payment_method': 'pesapal',
                'pesapal_consumer_key': $('#pesapal_consumer_key').val(),
                'pesapal_consumer_secret': $('#pesapal_consumer_secret').val(),
                'pesapal_ipn_id': $('#pesapal_ipn_id').val(),
                'pesapal_mode': $('#pesapal_mode').val(),
                'pesapal_status': $('#pesapal_status').is(':checked') ? 1 : 0
            },
            success: function(response) {
                if (response.status === 'success') {
                    window.location.reload();
                }
            }
        });
    });
</script>
