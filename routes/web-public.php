<?php

use App\Http\Controllers\HomeController;
use App\Http\Controllers\FileController;
use App\Http\Controllers\ImageController;
use App\Http\Controllers\LoginController;

use App\Http\Controllers\RegisterController;

use App\Http\Controllers\PublicUrlController;
use App\Http\Controllers\PublicLeadGdprController;
use App\Http\Controllers\FrontController;
use App\Http\Controllers\JobPortalController;
use App\Http\Controllers\PublicPageController;
use Illuminate\Support\Facades\Route;

Route::get('/', [FrontController::class, 'index'])->name('home');
Route::get('/p/{slug}', [FrontController::class, 'page'])->name('front.page');
Route::get('/services/{slug}', [FrontController::class, 'service'])->name('front.service');
Route::get('/objectives/{slug}', [FrontController::class, 'objective'])->name('front.objective');
Route::get('/public/careers', [JobPortalController::class, 'index'])->name('jobs.public_index');

Route::get('/services', [PublicPageController::class, 'services'])->name('public.services');
Route::get('/consultation', [PublicPageController::class, 'consultation'])->name('public.consultation');
Route::get('/knowledge-base', [PublicPageController::class, 'knowledgeBase'])->name('public.knowledge_base');
Route::get('/order-info', [PublicPageController::class, 'orders'])->name('public.orders');

// Service Booking Routes (requires authentication)
Route::middleware('auth')->group(function() {
    Route::get('/bookings', [\App\Http\Controllers\Front\ServicesController::class, 'index'])->name('bookings.index');
    Route::get('/services/{id}/book', [\App\Http\Controllers\Front\ServicesController::class, 'book'])->name('services.book');
    Route::post('/bookings', [\App\Http\Controllers\Front\ServicesController::class, 'storeBooking'])->name('bookings.store');
    
    // Payment routes
    Route::get('/checkout/{booking}', [\App\Http\Controllers\Front\PaymentController::class, 'checkout'])->name('checkout');
    Route::match(['get', 'post'], '/payment/pesapal', [\App\Http\Controllers\Front\PesapalPaymentController::class, 'process'])->name('payment.pesapal');
    Route::post('/payment/offline', [\App\Http\Controllers\Front\PaymentController::class, 'processOffline'])->name('payment.offline');
    Route::get('/payment/success/{booking}', [\App\Http\Controllers\Front\PaymentController::class, 'success'])->name('payment.success');
});

// Pesapal callbacks (no auth required)
Route::get('/payment/pesapal/callback', [\App\Http\Controllers\Front\PaymentController::class, 'callback'])->name('payment.pesapal.callback');
Route::get('/payment/pesapal/ipn', [\App\Http\Controllers\Front\PaymentController::class, 'ipn'])->name('payment.pesapal.ipn');



Route::get('/invitation/{code}', [RegisterController::class, 'invitation'])->name('invitation');
Route::post('/invitation/accept-invite', [RegisterController::class, 'acceptInvite'])->name('accept_invite');



Route::get('/change-lang/{locale}', [HomeController::class, 'changeLang'])->name('front.changeLang');
Route::get('front/show-image', [HomeController::class, 'showImage'])->name('front.public.show_image');
Route::get('front/show-piechart', [HomeController::class, 'showPieChart'])->name('front.public.show_piechart');

Route::get('/invoice/download/{id}', [HomeController::class, 'downloadInvoice'])->name('front.invoice_download');
Route::post('/invoice-payment-failed/{invoiceId}', [HomeController::class, 'invoicePaymentfailed'])->name('front.invoice_payment_failed');

Route::get('/lead-form/{id}', [HomeController::class, 'leadForm'])->name('front.lead_form');
Route::post('/lead-form/leadStore', [HomeController::class, 'leadStore'])->name('front.lead_store');
Route::get('/ticket-form/{id}', [HomeController::class, 'ticketForm'])->name('front.ticket_form');
Route::post('/lead-form/ticket-store', [HomeController::class, 'ticketStore'])->name('front.ticket_store');

Route::post('/contract/sign/{id}', [PublicUrlController::class, 'contractSign'])->name('front.contract.sign');
Route::get('/contract/download/{id}', [PublicUrlController::class, 'contractDownload'])->name('front.contract.download');
Route::get('/check-env', [PublicUrlController::class, 'checkEnv'])->name('front.check-env');
// Estimate Public url

Route::post('/estimate/decline/{id}', [PublicUrlController::class, 'estimateDecline'])->name('front.estimate.decline');
Route::post('/estimate/accept/{id}', [PublicUrlController::class, 'estimateAccept'])->name('front.estimate.accept');
Route::get('/estimate/download/{id}', [PublicUrlController::class, 'estimateDownload'])->name('front.estimate.download');



Route::post('/gantt-chart-data/{id}', [HomeController::class, 'ganttData'])->name('front.gantt_data');
Route::get('/gantt-chart/{hash}', [HomeController::class, 'gantt'])->name('front.gantt');

Route::get('/task-board/load-more/{hash}', [HomeController::class, 'taskboardLoadMore'])->name('front.taskboard.load_more');



Route::post('/proposal-action/{id}', [HomeController::class, 'proposalActionStore'])->name('front.proposal_action');
Route::get('/proposal/download/{id}', [HomeController::class, 'downloadProposal'])->name('front.download_proposal');



Route::get('/consent/l/{hash}', [PublicLeadGdprController::class, 'consent'])->name('front.gdpr.consent');
Route::post('/consent/remove-lead-request', [PublicLeadGdprController::class, 'learemoveLeadRequestd'])->name('front.gdpr.remove_lead_request');
Route::post('/consent/l/update/{lead}', [PublicLeadGdprController::class, 'updateConsent'])->name('front.gdpr.consent.update');

// Socialite routes
Route::get('/redirect/{provider}', [LoginController::class, 'redirect'])->name('social_login');
Route::get('/callback/{provider}', [LoginController::class, 'callback'])->name('social_login_callback');
Route::post('check-email', [LoginController::class, 'checkEmail'])->name('check_email');
Route::post('check-code', [LoginController::class, 'checkCode'])->name('check_code');
Route::get('resend-code', [LoginController::class, 'resendCode'])->name('resend_code');

// Payment routes
Route::post('pesapal/register-ipn', [\App\Http\Controllers\Payment\PesapalController::class, 'registerIpn'])->name('pesapal.register-ipn');
Route::post('pesapal/pay/{id}', [\App\Http\Controllers\Payment\PesapalController::class, 'paymentWithPesapal'])->name('pesapal.pay');
Route::get('pesapal/callback/{id}/{hash}', [\App\Http\Controllers\Payment\PesapalController::class, 'callback'])->name('pesapal.callback');
Route::any('pesapal/webhook/{hash}', [\App\Http\Controllers\Payment\PesapalController::class, 'webhook'])->name('pesapal.webhook');

Route::post('setup-account', [RegisterController::class, 'setupAccount'])->name('setup_account');

// Get quill image uploaded
Route::get('quill-image/{image}', [ImageController::class, 'getImage'])->name('image.getImage');

// Cropper Model
Route::get('cropper/{element}', [ImageController::class, 'cropper'])->name('cropper');

// Sync user permissions
Route::get('sync-user-permissions', [HomeController::class, 'syncPermissions'])->name('sync_user_permissions');

Route::get('file/{type}/{path}', [FileController::class, 'getFile'])->name('file.getFile');

// SIGNED URLS ->middleware('signed')
Route::get('/proposal/{hash}', [HomeController::class, 'proposal'])->name('front.proposal')->middleware('signed');
Route::get('/contract/{hash}', [PublicUrlController::class, 'contractView'])->name('front.contract.show')->middleware('signed');
Route::get('/estimate/{hash}', [PublicUrlController::class, 'estimateView'])->name('front.estimate.show')->middleware('signed');
Route::get('/invoice/{hash}', [HomeController::class, 'invoice'])->name('front.invoice');
Route::get('/task-board/{hash}', [HomeController::class, 'taskboard'])->name('front.taskboard');
Route::get('/task/{id}', [HomeController::class, 'taskDetail'])->name('front.task_detail');
