<?php

namespace App\Http\Controllers\Front;

use App\Http\Controllers\Controller;
use App\Models\Product;
use App\Models\ServiceBooking;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class ServicesController extends Controller
{
    /**
     * Show user's bookings
     */
    public function index()
    {
        $bookings = ServiceBooking::with(['product', 'payment'])
            ->where('user_id', Auth::id())
            ->orderBy('created_at', 'desc')
            ->paginate(10);
        
        return view('front.services.bookings', compact('bookings'));
    }

    /**
     * Show the booking form for a service
     */
    public function book($id)
    {
        $product = Product::with('category')->findOrFail($id);
        
        return view('front.services.book', compact('product'));
    }

    /**
     * Store a new booking
     */
    public function storeBooking(Request $request)
    {
        $validated = $request->validate([
            'product_id' => 'required|exists:products,id',
            'booking_date' => 'required|date|after_or_equal:today',
            'booking_time' => 'nullable|date_format:H:i',
            'customer_notes' => 'nullable|string|max:1000',
            'terms_accepted' => 'required|accepted',
        ]);

        // Get the product
        $product = Product::findOrFail($validated['product_id']);

        // Create the booking
        $booking = ServiceBooking::create([
            'user_id' => Auth::id(),
            'product_id' => $product->id,
            'booking_reference' => ServiceBooking::generateReference(),
            'booking_date' => $validated['booking_date'],
            'booking_time' => $validated['booking_time'] ?? null,
            'total_amount' => $product->price,
            'status' => 'pending',
            'payment_status' => 'pending',
            'customer_notes' => $validated['customer_notes'] ?? null,
        ]);

        // Redirect to checkout
        return redirect()->route('checkout', $booking->id)
            ->with('success', 'Booking created successfully! Please complete payment.');
    }
}
