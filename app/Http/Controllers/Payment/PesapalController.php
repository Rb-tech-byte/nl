<?php

namespace App\Http\Controllers\Payment;

use App\Helper\Reply;
use App\Models\Invoice;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Log;
use App\Services\PesapalService;

class PesapalController extends Controller
{
    protected $pesapalService;

    public function __construct(PesapalService $pesapalService)
    {
        parent::__construct();
        $this->pesapalService = $pesapalService;
    }

    public function registerIpn()
    {
         $token = $this->pesapalService->getAuthToken();
         
         if (!$token) {
             return Reply::error('Failed to get Access Token. Check credentials.');
         }

         $result = $this->pesapalService->registerIPN($token);

         if ($result) {
             return Reply::successWithData('IPN Registered Successfully', ['ipn_id' => $result['ipn_id'] ?? null, 'url' => $result['url'] ?? '']);
         }
         
         return Reply::error('Failed to register IPN');
    }

    public function paymentWithPesapal(Request $request, $id)
    {
        $invoice = Invoice::findOrFail($id);
        
        $result = $this->pesapalService->initiatePayment($invoice, 'invoice');

        if ($result['success'] && !empty($result['redirect_url'])) {
             return Reply::dataOnly(['success' => true, 'redirect_url' => $result['redirect_url']]);
        }

        return Reply::error($result['message'] ?? 'Payment initiation failed. Please try again.');
    }
    
    public function callback(Request $request, $id, $hash)
    {
        $orderTrackingId = $request->OrderTrackingId;
        $merchantReference = $request->MerchantReference;
        
        if ($orderTrackingId) {
             $status = $this->pesapalService->getPaymentStatus($orderTrackingId);
             
             if ($status) {
                 $paymentStatus = $status['payment_status_description'] ?? 'Failed';
                 
                 if ($paymentStatus == 'Completed') {
                     $amount = $status['amount'] ?? 0;
                     $this->makePayment($id, $amount, $orderTrackingId, 'paid');
                     
                     return redirect(route('front.invoice', $hash))->with('success', 'Payment Successful');
                 } elseif ($paymentStatus == 'Failed') {
                     return redirect(route('front.invoice', $hash))->with('error', 'Payment Failed');
                 }
             }
        }
         
         return redirect(route('front.invoice', $hash))->with('info', 'Payment Processing. Please wait for confirmation.');
    }
    
    public function webhook(Request $request) 
    {
        $orderTrackingId = $request->input('OrderTrackingId');
        $merchantReference = $request->input('MerchantReference');
        $notificationType = $request->input('notification_type');
        
        Log::info('Pesapal Webhook Received: ' . json_encode($request->all()));

        if ($notificationType == 'CHANGE' && $orderTrackingId) {
             $status = $this->pesapalService->getPaymentStatus($orderTrackingId);
             
             if ($status) {
                 $paymentStatus = $status['payment_status_description'] ?? 'Failed';
                 
                 // merchantReference format: invoiceId-timestamp
                 $parts = explode('-', $merchantReference);
                 $invoiceId = $parts[0] ?? null;

                 if ($invoiceId && $paymentStatus == 'Completed') {
                     $amount = $status['amount'] ?? 0;
                     $this->makePayment($invoiceId, $amount, $orderTrackingId, 'paid');
                 }
                 
                 return response()->json([
                     'orderNotificationType' => 'CHANGE',
                     'orderTrackingId' => $orderTrackingId,
                     'orderMerchantReference' => $merchantReference,
                     'status' => 200
                 ]);
             }
        }
        
        return response()->json(['status' => 500]);
    }

    private function makePayment($invoiceId, $amount, $transactionId, $status) {
        $invoice = Invoice::find($invoiceId);
        if ($invoice && $invoice->status != 'paid') {
            $payment = new \App\Models\Payment();
            $payment->invoice_id = $invoice->id;
            $payment->amount = $amount;
            $payment->gateway = 'Pesapal';
            $payment->transaction_id = $transactionId;
            $payment->paid_on = now();
            $payment->status = 'complete';
            $payment->currency_id = $invoice->currency_id;
            $payment->save();

            $invoice->status = 'paid';
            $invoice->save();
        }
    }
}

