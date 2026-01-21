<?php

namespace Modules\RestAPI\Http\Controllers;

use App\Models\Company;
use Froiden\RestAPI\ApiController;
use Illuminate\Support\Facades\App;
use Illuminate\Support\Facades\Log;

class ApiBaseController extends ApiController
{
    protected $company;
    protected $user;

    public function __construct()
    {
        parent::__construct();

        // Set default guard to API
        config(['auth.defaults.guard' => 'api']);

        // Initialize locale
        $this->setLocale();

        // Set company and user if authenticated
        if (auth()->check()) {
            $this->user = auth()->user();
            $this->company = company();
        }
    }

    /**
     * Set application locale based on user preference or company default
     */
    protected function setLocale()
    {
        $userLocale = 'en';

        try {
            if (!auth()->user()) {
                // Get company default locale for unauthenticated requests
                $setting = Company::select('locale')->first();

                if ($setting && $setting->locale) {
                    $userLocale = $setting->locale;
                }
            } else {
                // Get authenticated user's locale
                $user = auth()->user();
                $userLocale = $user->locale ?? 'en';
            }

            App::setLocale($userLocale);
        } catch (\Exception $e) {
            Log::error('Error setting locale in API: ' . $e->getMessage());
            App::setLocale('en');
        }
    }

    /**
     * Validate request data with custom error messages
     *
     * @param array $rules
     * @param array $messages
     * @return array
     */
    protected function validateRequest(array $rules, array $messages = [])
    {
        return request()->validate($rules, $messages);
    }

    /**
     * Check if user has permission
     *
     * @param string $permission
     * @return bool
     */
    protected function hasPermission(string $permission): bool
    {
        if (!$this->user) {
            return false;
        }

        return $this->user->hasPermissionTo($permission);
    }

    /**
     * Get paginated response
     *
     * @param $query
     * @param int $perPage
     * @return array
     */
    protected function getPaginatedResponse($query, int $perPage = 15): array
    {
        $data = $query->paginate($perPage);

        return [
            'data' => $data->items(),
            'pagination' => [
                'total' => $data->total(),
                'per_page' => $data->perPage(),
                'current_page' => $data->currentPage(),
                'last_page' => $data->lastPage(),
                'from' => $data->firstItem(),
                'to' => $data->lastItem(),
            ]
        ];
    }

    /**
     * Log API activity
     *
     * @param string $action
     * @param array $data
     */
    protected function logActivity(string $action, array $data = [])
    {
        try {
            Log::channel('api')->info($action, array_merge([
                'user_id' => $this->user->id ?? null,
                'ip' => request()->ip(),
                'user_agent' => request()->userAgent(),
            ], $data));
        } catch (\Exception $e) {
            // Silently fail if logging fails
        }
    }

    /**
     * Handle API exceptions consistently
     *
     * @param \Exception $e
     * @param string $message
     * @return \Illuminate\Http\JsonResponse
     */
    protected function handleException(\Exception $e, string $message = 'An error occurred')
    {
        Log::error('API Error: ' . $e->getMessage(), [
            'exception' => get_class($e),
            'file' => $e->getFile(),
            'line' => $e->getLine(),
            'trace' => $e->getTraceAsString()
        ]);

        $statusCode = method_exists($e, 'getStatusCode') ? $e->getStatusCode() : 500;

        return response()->json([
            'status' => 'error',
            'message' => $message,
            'error' => config('app.debug') ? $e->getMessage() : null,
        ], $statusCode);
    }
}
