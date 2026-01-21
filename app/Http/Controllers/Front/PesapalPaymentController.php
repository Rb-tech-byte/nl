<?php

namespace App\Http\Controllers\Front;

use App\Http\Controllers\Controller;
use App\Models\ServiceBooking;
use App\Models\PaymentGatewayCredentials;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Http;

class PesapalPaymentController extends Controller
{
    public function process(Request $request)
    {
        Log::info('PesapalPaymentController::process hit', ['method' => $request->method(), 'all' => $request->all()]);
        
        try {
            Log::info('=== PESAPAL PAYMENT START ===', ['method' => $request->method(), 'booking_id' => $request->booking_id ?? 'null']);

            if ($request->isMethod('get')) {
                return redirect()->route('bookings.index')->with('error', 'Invalid request method. Please submit the payment form.');
            }
            
            $request->validate([
                'booking_id' => 'required|integer|exists:service_bookings,id'
            ]);

            // Get booking
            $booking = ServiceBooking::findOrFail($request->booking_id);
            
            $pesapalService = new \App\Services\PesapalService();
            $result = $pesapalService->initiatePayment($booking, 'booking');
            
            if ($result['success']) {
                $redirectUrl = $result['redirect_url'];
                Log::info('=== PESAPAL PAYMENT SUCCESS ===', ['redirect_url' => $redirectUrl]);
                
                if ($request->ajax()) {
                    return response()->json([
                        'success' => true,
                        'redirect_url' => $redirectUrl
                    ]);
                }
                
                if (empty($redirectUrl)) {
                    return back()->with('error', 'Pesapal did not return a valid redirect URL.');
                }
                
                // Return iframe view instead of redirect
                return view('front.payments.pesapal_frame', ['iframeUrl' => $redirectUrl]);
            }
            
            // Failure
            Log::error('Pesapal initiation failed', ['result' => $result]);
            
             if ($request->ajax()) {
                return response()->json([
                    'error' => $result['message'] ?? 'Payment initiation failed'
                ], 500);
            }

            return back()->with('error', $result['message'] ?? 'Payment initiation failed');
            
        } catch (\Exception $e) {
            Log::error('=== PESAPAL ERROR ===', [
                'message' => $e->getMessage(),
                'trace' => $e->getTraceAsString()
            ]);
            
            if ($request->ajax()) {
                return response()->json([
                    'error' => 'Payment error: ' . $e->getMessage()
                ], 500);
            }

            return back()->with('error', 'Payment error: ' . $e->getMessage());
        }
    }
}
