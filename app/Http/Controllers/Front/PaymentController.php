<?php

namespace App\Http\Controllers\Front;

use App\Http\Controllers\Controller;
use App\Models\ServiceBooking;
use App\Models\ServicePayment;
use App\Services\PesapalService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;

class PaymentController extends Controller
{
    protected $pesapalService;

    public function __construct(PesapalService $pesapalService)
    {
        $this->pesapalService = $pesapalService;
    }

    /**
     * Show payment checkout page
     */
    public function checkout($bookingId)
    {
        $booking = ServiceBooking::with(['product', 'user'])
            ->where('id', $bookingId)
            ->where('user_id', Auth::id())
            ->firstOrFail();

        // Check if already paid
        if ($booking->isPaid()) {
            return redirect()->route('payment.success', $booking->id)
                ->with('info', 'This booking has already been paid.');
        }

        $offlinePayment = config('pesapal.offline_payment');

        return view('front.payments.checkout', compact('booking', 'offlinePayment'));
    }

    /**
     * Process Pesapal payment
     */
    public function processPesapal(Request $request)
    {
        $validated = $request->validate([
            'booking_id' => 'required|exists:service_bookings,id',
        ]);

        $booking = ServiceBooking::where('id', $validated['booking_id'])
            ->where('user_id', Auth::id())
            ->firstOrFail();

        // Check if already paid
        if ($booking->isPaid()) {
            return redirect()->route('payment.success', $booking->id)
                ->with('info', 'This booking has already been paid.');
        }

        // Initiate Pesapal payment
        $result = $this->pesapalService->initiatePayment($booking);

        if ($result['success']) {
            // Update booking payment method
            $booking->update(['payment_method' => 'pesapal']);

            // Redirect to Pesapal
            return redirect($result['redirect_url']);
        }

        return back()->with('error', $result['message'] ?? 'Failed to initiate payment. Please try again.');
    }

    /**
     * Process offline payment
     */
    public function processOffline(Request $request)
    {
        $validated = $request->validate([
            'booking_id' => 'required|exists:service_bookings,id',
            'proof_of_payment' => 'required|image|max:2048',
        ]);

        $booking = ServiceBooking::where('id', $validated['booking_id'])
            ->where('user_id', Auth::id())
            ->firstOrFail();

        // Check if already paid
        if ($booking->isPaid()) {
            return redirect()->route('payment.success', $booking->id)
                ->with('info', 'This booking has already been paid.');
        }

        // Upload proof of payment
        $proofPath = null;
        if ($request->hasFile('proof_of_payment')) {
            $proofPath = $request->file('proof_of_payment')->store('payment-proofs', 'public');
        }

        // Create payment record
        ServicePayment::create([
            'booking_id' => $booking->id,
            'amount' => $booking->total_amount,
            'payment_method' => 'offline',
            'status' => 'pending',
            'proof_of_payment' => $proofPath,
        ]);

        // Update booking
        $booking->update([
            'payment_method' => 'offline',
            'payment_status' => 'pending',
        ]);

        return redirect()->route('payment.success', $booking->id)
            ->with('success', 'Payment proof uploaded successfully! We will verify and confirm your booking soon.');
    }

    /**
     * Pesapal callback handler
     */
    public function callback(Request $request)
    {
        $orderTrackingId = $request->query('OrderTrackingId');
        $merchantReference = $request->query('OrderMerchantReference');

        if (!$orderTrackingId || !$merchantReference) {
            return redirect()->route('public.services')
                ->with('error', 'Invalid payment callback.');
        }

        // Handle the callback
        $success = $this->pesapalService->handleCallback($orderTrackingId, $merchantReference);

        // Find the booking
        $booking = ServiceBooking::where('booking_reference', $merchantReference)->first();

        if (!$booking) {
            return redirect()->route('public.services')
                ->with('error', 'Booking not found.');
        }

        if ($success) {
            return redirect()->route('payment.success', $booking->id)
                ->with('success', 'Payment successful! Your booking is confirmed.');
        }

        return redirect()->route('checkout', $booking->id)
            ->with('error', 'Payment verification failed. Please try again or contact support.');
    }

    /**
     * Pesapal IPN handler
     */
    public function ipn(Request $request)
    {
        $orderTrackingId = $request->query('OrderTrackingId');
        $merchantReference = $request->query('OrderMerchantReference');

        if ($orderTrackingId && $merchantReference) {
            $this->pesapalService->handleCallback($orderTrackingId, $merchantReference);
        }

        return response()->json(['status' => 'received']);
    }

    /**
     * Payment success page
     */
    public function success($bookingId)
    {
        $booking = ServiceBooking::with(['product', 'user', 'payment'])
            ->where('id', $bookingId)
            ->where('user_id', Auth::id())
            ->firstOrFail();

        return view('front.payments.success', compact('booking'));
    }
}
