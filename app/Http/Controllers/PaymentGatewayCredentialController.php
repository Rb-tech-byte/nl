<?php

namespace App\Http\Controllers;

use App\Helper\Reply;
use App\Http\Requests\PaymentGateway\UpdateGatewayCredentials;
use App\Models\Currency;
use App\Models\OfflinePaymentMethod;
use App\Models\PaymentGatewayCredentials;
use Illuminate\Contracts\Encryption\DecryptException;

class PaymentGatewayCredentialController extends AccountBaseController
{

    public function __construct()
    {
        parent::__construct();
        $this->pageTitle = 'app.menu.paymentGatewayCredential';
        $this->activeSettingMenu = 'payment_gateway_settings';
        $this->middleware(function ($request, $next) {
            abort_403(user()->permission('manage_payment_setting') !== 'all');

            return $next($request);
        });
    }

    public function index()
    {
        $this->credentials = PaymentGatewayCredentials::first();
        
        if (!$this->credentials) {
            $this->credentials = new PaymentGatewayCredentials();
            $this->credentials->company_id = company()->id ?? 1;
            $this->credentials->save();
        }

        $this->offlineMethods = OfflinePaymentMethod::all();
        $this->currencies = Currency::all();
        $this->updateRoute = route('payment-gateway-settings.update', [$this->credentials->id]);
        $hash = $this->company->hash;

        $tab = request('tab');

        // TODO: to be removed in future updates
        $this->fixPayloadMismatch($this->credentials);

        switch ($tab) {
        case 'pesapal':

            $this->webhookRoute = route('pesapal.webhook', [$hash]);
            $this->view = 'payment-gateway-settings.ajax.pesapal';
            break;
        case 'offline':
            $this->view = 'payment-gateway-settings.ajax.offline';
            break;
        default:
            $this->webhookRoute = route('pesapal.webhook', [$hash]);
            $this->view = 'payment-gateway-settings.ajax.pesapal';
            break;
        }

        $this->activeTab = $tab ?: 'pesapal';

        if (request()->ajax()) {
            return $this->returnAjax($this->view);
        }

        return view('payment-gateway-settings.index', $this->data);
    }

    /**
     * @throws \Illuminate\Auth\Access\AuthorizationException
     * @throws \Froiden\RestAPI\Exceptions\RelatedResourceNotFoundException
     */
    public function update(UpdateGatewayCredentials $request, $id)
    {
        $credential = PaymentGatewayCredentials::findOrFail($id);

        $method = $request->payment_method;

        switch ($method) {
        case 'pesapal':
            $this->pesapal($request, $credential);
            break;
        }

        $credential->save();

        return Reply::success(__('messages.updateSuccess'));

    }

    private function pesapal($request, $credential)
    {
        $credential->pesapal_consumer_key = $request->pesapal_consumer_key;
        $credential->pesapal_consumer_secret = $request->pesapal_consumer_secret;
        $credential->pesapal_ipn_id = $request->pesapal_ipn_id;
        $credential->pesapal_mode = $request->pesapal_mode;
        $credential->pesapal_status = ($request->pesapal_status) ? 'active' : 'deactive';
    }

    public function fixPayloadMismatch($gateway)
    {
        $casts = (new PaymentGatewayCredentials())->getCasts();

        // Filter out the encrypted fields
        $encryptedFields = array_keys(array_filter($casts, function ($value) {
            return $value === 'encrypted';
        }));

        try {
            // Attempt to access each encrypted field to check for decryption issues
            foreach ($encryptedFields as $field) {
                $gateway->$field;
            }
        } catch (DecryptException $e) {
            // If a decryption error occurs, set each encrypted field to null
            // when we get message like below set as null or o
            // The MAC is invalid.
            // The payload is invalid.
            foreach ($encryptedFields as $field) {
                $gateway->$field = null;
            }
            // Save the credentials after setting fields to null
            $gateway->save();
        }
    }

}
