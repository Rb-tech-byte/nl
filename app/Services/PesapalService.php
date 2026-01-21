<?php

namespace App\Services;

use App\Models\ServiceBooking;
use App\Models\ServicePayment;
use Modules\Research\Entities\ResearchProjectPayment;
use App\Models\PaymentGatewayCredentials;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class PesapalService
{
    protected $consumerKey;
    protected $consumerSecret;
    protected $baseUrl;
    protected $callbackUrl;
    protected $ipnUrl;
    protected $ipnId;

    public function __construct()
    {
        try {
            $credentials = PaymentGatewayCredentials::first();
        } catch (\Exception $e) {
            Log::error('Pesapal: Database error loading credentials: ' . $e->getMessage());
            $credentials = null;
        }
        
        // Initialize with safe defaults
        $this->consumerKey = null;
        $this->consumerSecret = null;
        $this->ipnId = null;
        $this->baseUrl = 'https://cybqa.pesapal.com/pesapalv3';
        $this->callbackUrl = route('payment.pesapal.callback');
        $this->ipnUrl = route('payment.pesapal.ipn');
        
        if (!$credentials) {
            Log::warning('Pesapal: No payment gateway credentials found in DB.');
            return;
        }
        
        // Load from database with error handling for encryption
        try {
            $this->consumerKey = $credentials->pesapal_consumer_key;
            $this->consumerSecret = $credentials->pesapal_consumer_secret;
            $this->ipnId = $credentials->pesapal_ipn_id;
            
            // Set base URL based on mode
             $this->baseUrl = ($credentials->pesapal_mode === 'live') 
                ? 'https://pay.pesapal.com/v3' 
                : 'https://cybqa.pesapal.com/pesapalv3';
                
            Log::info('Pesapal Service Initialized', [
                'has_key' => !empty($this->consumerKey),
                'mode' => $credentials->pesapal_mode
            ]);

        } catch (\Exception $e) {
            Log::error('Pesapal: Credential Decryption Failed. Please re-save settings. Error: ' . $e->getMessage());
            // Keys remain null, subsequent calls will fail gracefully with logged errors instead of 500 crash
        }
    }

    /**
     * Get authentication token from Pesapal
     */
    /**
     * Get authentication token from Pesapal
     */
    public function getAuthToken()
    {
        try {
            $url = "{$this->baseUrl}/api/Auth/RequestToken";
            Log::info("Pesapal: Requesting Token from $url");
            
            // Use withoutVerifying() for local development (WAMP/XAMPP often lack CA certs)
            $response = Http::withoutVerifying()->post($url, [
                'consumer_key' => $this->consumerKey,
                'consumer_secret' => $this->consumerSecret,
            ]);

            if ($response->successful()) {
                $data = $response->json();
                Log::info('Pesapal: Token received successfully');
                return $data['token'] ?? null;
            }

            Log::error('Pesapal Auth Failed', [
                'status' => $response->status(), 
                'body' => $response->body(),
                'keys_present' => !empty($this->consumerKey) && !empty($this->consumerSecret)
            ]);
            
            return null;
        } catch (\Exception $e) {
            Log::error('Pesapal Auth Exception: ' . $e->getMessage());
            return null;
        }
    }

    /**
     * Register IPN URL with Pesapal
     */
    public function registerIPN($token)
    {
        try {
            $companyHash = \App\Models\Company::first()->hash ?? 'default';
            $webhookUrl = route('pesapal.webhook', ['hash' => $companyHash]);

            $response = Http::withoutVerifying()
                ->withToken($token)
                ->post("{$this->baseUrl}/api/URLSetup/RegisterIPN", [
                    'url' => $webhookUrl,
                    'ipn_notification_type' => 'POST'
                ]);

            if ($response->successful()) {
                return $response->json();
            }

            Log::error('Pesapal IPN Registration Failed', ['body' => $response->body()]);
            return null;
        } catch (\Exception $e) {
            Log::error('Pesapal IPN Registration Exception: ' . $e->getMessage());
            return null;
        }
    }

    /**
     * Initiate payment with Pesapal
     */
    public function initiatePayment($model, $type = 'booking')
    {
        try {
            // Get auth token
            $token = $this->getAuthToken();
            if (!$token) {
                 return ['success' => false, 'message' => 'Failed to authenticate with Pesapal (Check API Keys)'];
            }

            // Prepare payment data
            if ($type === 'booking') {
                $merchantReference = 'BK-' . $model->id . '-' . time(); // Consistent with Front controller
                $amount = number_format((float)$model->total_amount, 2, '.', '');
                if ($amount <= 0) {
                     return ['success' => false, 'message' => 'Invalid amount.'];
                }
                $description = "Payment for {$model->product->name}";
                $callbackUrl = route('payment.pesapal.callback');
                $email = $model->user->email;
                $phone = $model->user->mobile ?? '';
                $firstName = $model->user->name;
            } elseif ($type === 'invoice') {
                $merchantReference = $model->id . '-' . time();
                $amount = number_format((float)$model->amountDue(), 2, '.', '');
                if ($amount <= 0) {
                     return ['success' => false, 'message' => 'Invoice is already paid or amount is zero.'];
                }
                $description = "Invoice #{$model->invoice_number}";
                $hash = $model->hash;
                Log::info("Pesapal Invoice Hash for callback: {$hash} (ID: {$model->id})");
                $callbackUrl = route('pesapal.callback', ['id' => $model->id, 'hash' => $hash]);
                $client = $model->client ?: $model->project->client;
                $email = $client->email;
                $phone = $client->mobile ?? '';
                $firstName = $client->name;
            } elseif ($type === 'research') {
                $merchantReference = 'RES-' . $model->id . '-' . time();
                $amount = number_format((float)$model->price, 2, '.', ''); // Assuming price field
                if ($amount <= 0) {
                     return ['success' => false, 'message' => 'Invalid amount.'];
                }
                $description = "Research Project: {$model->title}";
                $callbackUrl = route('research.payment.pesapal.callback'); // Need to create this route
                $email = $model->client->email; // Assuming client relationship
                $phone = $model->client->mobile ?? '';
                $firstName = $model->client->name;
            } else {
                 throw new \Exception('Invalid payment type');
            }
            
            $paymentData = [
                'id' => $merchantReference,
                'currency' => 'TZS',
                'amount' => $amount,
                'description' => $description,
                'callback_url' => $callbackUrl,
                'notification_id' => trim($this->ipnId), // Ensure no whitespace
                'billing_address' => [
                    'email_address' => $email,
                    'phone_number' => $phone,
                    'country_code' => 'TZ',
                    'first_name' => $firstName,
                    'middle_name' => '',
                    'last_name' => '',
                    'line_1' => '',
                    'line_2' => '',
                    'city' => '',
                    'state' => '',
                    'postal_code' => '',
                    'zip_code' => '',
                ],
            ];

            // Submit order to Pesapal
            $response = Http::withoutVerifying()->withToken($token)->post("{$this->baseUrl}/api/Transactions/SubmitOrderRequest", $paymentData);

            if ($response->successful()) {
                $data = $response->json();
                
                Log::info('Pesapal Payment Response', $data);

                if (empty($data['redirect_url'])) {
                    Log::error('Pesapal missing redirect_url in response', $data);
                    return [
                        'success' => false,
                        'message' => 'Pesapal API Error: Redirect URL missing. ' . json_encode($data),
                    ];
                }

                if ($type === 'booking') {
                    // Create payment record for booking
                    ServicePayment::create([
                        'booking_id' => $model->id,
                        'amount' => $amount,
                        'payment_method' => 'pesapal',
                        'pesapal_tracking_id' => $data['order_tracking_id'] ?? null,
                        'pesapal_merchant_reference' => $merchantReference,
                        'status' => 'pending',
                    ]);
                } elseif ($type === 'research') {
                     // Create payment record for research
                    ResearchProjectPayment::create([
                        'research_project_id' => $model->id,
                        'amount' => $amount,
                        'payment_method' => 'pesapal',
                        'pesapal_tracking_id' => $data['order_tracking_id'] ?? null,
                        'pesapal_merchant_reference' => $merchantReference,
                        'status' => 'pending',
                        'payment_data' => $data,
                    ]);
                }
                
                // For Invoice, we typically wait for IPN/Callback to create the Payment record,
                // or the controller can handle it if needed.

                return [
                    'success' => true,
                    'redirect_url' => $data['redirect_url'] ?? null,
                    'order_tracking_id' => $data['order_tracking_id'] ?? null,
                ];
            }

            Log::error('Pesapal Payment Initiation Error: ' . $response->body());
            return [
                'success' => false,
                'message' => 'Failed to initiate payment. Provider returned error: ' . $response->status(),
            ];
        } catch (\Exception $e) {
            Log::error('Pesapal Payment Exception: ' . $e->getMessage());
            return [
                'success' => false,
                'message' => $e->getMessage(),
            ];
        }
    }

    /**
     * Get payment status from Pesapal
     */
    public function getPaymentStatus($orderTrackingId)
    {
        try {
            $token = $this->getAuthToken();
            if (!$token) {
                throw new \Exception('Failed to get Pesapal auth token');
            }

            $response = Http::withoutVerifying()->withToken($token)->get("{$this->baseUrl}/api/Transactions/GetTransactionStatus", [
                'orderTrackingId' => $orderTrackingId,
            ]);

            if ($response->successful()) {
                return $response->json();
            }

            Log::error('Pesapal Status Check Error: ' . $response->body());
            return null;
        } catch (\Exception $e) {
            Log::error('Pesapal Status Exception: ' . $e->getMessage());
            return null;
        }
    }

    /**
     * Handle Pesapal callback
     */
    public function handleCallback($orderTrackingId, $merchantReference)
    {
        try {
            // Get payment status
            $status = $this->getPaymentStatus($orderTrackingId);
            
            if (!$status) {
                return false;
            }

            // Find payment record
            $payment = ServicePayment::where('pesapal_tracking_id', $orderTrackingId)
                ->orWhere('pesapal_merchant_reference', $merchantReference)
                ->first();

            if (!$payment && strpos($merchantReference, 'RES-') === 0) {
                $payment = ResearchProjectPayment::where('pesapal_tracking_id', $orderTrackingId)
                    ->orWhere('pesapal_merchant_reference', $merchantReference)
                    ->first();
            }

            if (!$payment) {
                Log::error("Payment not found for tracking ID: {$orderTrackingId}");
                return false;
            }

            // Update payment status
            $paymentStatus = $status['payment_status_description'] ?? '';
            $transactionId = $status['confirmation_code'] ?? '';

            if (strtolower($paymentStatus) === 'completed') {
                $payment->update([
                    'status' => 'success',
                    'transaction_id' => $transactionId,
                    'payment_data' => $status,
                    'verified_at' => now(),
                ]);

                // Update booking or research project
                if ($payment instanceof ServicePayment) {
                    $payment->booking->update([
                        'payment_status' => 'paid',
                        'payment_reference' => $transactionId,
                        'status' => 'confirmed',
                    ]);
                } elseif ($payment instanceof ResearchProjectPayment) {
                    $payment->project->update([
                        'payment_status' => 'paid', // Update status on project
                    ]);
                }

                return true;
            } elseif (strtolower($paymentStatus) === 'failed') {
                $payment->update([
                    'status' => 'failed',
                    'payment_data' => $status,
                ]);

                if ($payment instanceof ServicePayment) {
                    $payment->booking->update([
                        'payment_status' => 'failed',
                    ]);
                } elseif ($payment instanceof ResearchProjectPayment) {
                     // Maybe log or no-op
                }
            }

            return false;
        } catch (\Exception $e) {
            Log::error('Pesapal Callback Exception: ' . $e->getMessage());
            return false;
        }
    }

    /**
     * Verify payment status
     */
    public function verifyPayment($orderTrackingId)
    {
        $status = $this->getPaymentStatus($orderTrackingId);
        
        if (!$status) {
            return false;
        }

        $paymentStatus = $status['payment_status_description'] ?? '';
        return strtolower($paymentStatus) === 'completed';
    }
}
