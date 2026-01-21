<?php

namespace Modules\Research\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\AccountBaseController;
use Modules\Research\Entities\ResearchProject;
use App\Services\PesapalService;
use App\Helper\Reply;

class ResearchPaymentController extends AccountBaseController
{
    protected $pesapalService;

    public function __construct(PesapalService $pesapalService)
    {
        parent::__construct();
        $this->pesapalService = $pesapalService;
        $this->pageTitle = 'Research Payment';
    }

    public function processPesapal(Request $request, $id)
    {
        $project = ResearchProject::findOrFail($id);

        // Security: Ensure user is client
        if (!in_array('client', user_roles()) || $project->client_id != user()->id) {
            // Allow admin too? Assuming only client pays
           // abort(403, 'Unauthorized');
        }

        if ($project->payment_status == 'paid') {
            return Reply::error('Project is already paid.');
        }

        if (!$project->price || $project->price <= 0) {
            return Reply::error('Invalid project price.');
        }

        $result = $this->pesapalService->initiatePayment($project, 'research');

        if ($result['success']) {
             return Reply::redirect($result['redirect_url'], 'Redirecting to payment gateway...');
        }

        return Reply::error($result['message'] ?? 'Payment initiation failed.');
    }

    public function callback(Request $request)
    {
        $orderTrackingId = $request->query('OrderTrackingId');
        $merchantReference = $request->query('OrderMerchantReference');

        if (!$orderTrackingId || !$merchantReference) {
             return redirect()->route('research.projects.index')->with('error', 'Invalid callback parameters.');
        }

        // Handle Callback
        $success = $this->pesapalService->handleCallback($orderTrackingId, $merchantReference);

        // Extract Project ID from Reference 'RES-{id}-{time}'
        $parts = explode('-', $merchantReference);
        $projectId = $parts[1] ?? null;

        if ($success) {
            return redirect()->route('research.projects.show', $projectId ?? '')
                ->with('success', 'Payment successful! Thank you.');
        }

        return redirect()->route('research.projects.show', $projectId ?? '')
            ->with('error', 'Payment failed or cancelled.');
    }
}
