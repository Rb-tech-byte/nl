<?php

namespace Modules\RestAPI\Http\Controllers;

use App\Http\Controllers\AccountBaseController;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Carbon\Carbon;

class ApiTokenController extends AccountBaseController
{
    public function __construct()
    {
        parent::__construct();
        $this->pageTitle = 'API Token Management';

    }

    /**
     * Display the token management page
     */
    public function index()
    {
        $this->pageTitle = 'API Token Management';
        
        // Get current user's tokens
        $userTokens = user()->tokens()
            ->orderBy('created_at', 'desc')
            ->get()
            ->map(function($token) {
                return [
                    'id' => $token->id,
                    'name' => $token->name,
                    'abilities' => $token->abilities,
                    'created_at' => $token->created_at->format('Y-m-d H:i:s'),
                    'last_used_at' => $token->last_used_at ? $token->last_used_at->format('Y-m-d H:i:s') : 'Never',
                    'expires_at' => $token->expires_at ? $token->expires_at->format('Y-m-d H:i:s') : 'Never',
                ];
            });

        return view('restapi::tokens.index', array_merge($this->data, [
            'userTokens' => $userTokens,
            'pageTitle' => $this->pageTitle
        ]));
    }

    /**
     * Generate a new API token
     */
    public function generate(Request $request)
    {
        $request->validate([
            'token_name' => 'required|string|max:255',
            'expires_in_days' => 'required|integer|min:1|max:365'
        ]);

        $user = user();
        $tokenName = $request->token_name;
        $expiresInDays = $request->expires_in_days;
        
        $expiry = now()->addDays($expiresInDays);
        $claims = [
            'exp' => (int)$expiry->getTimestamp(),
            'remember' => 1,
            'type' => 1
        ];

        $token = $user->createToken($tokenName, ['*'], $expiry, $claims);

        return response()->json([
            'status' => 'success',
            'message' => 'API token generated successfully',
            'data' => [
                'token' => $token->plainTextToken,
                'token_id' => $token->accessToken->id,
                'name' => $tokenName,
                'expires_at' => $expiry->format('Y-m-d H:i:s'),
                'expires_in_days' => $expiresInDays
            ]
        ]);
    }

    /**
     * Revoke a specific token
     */
    public function revoke(Request $request, $tokenId)
    {
        $user = user();
        
        $token = $user->tokens()->where('id', $tokenId)->first();
        
        if (!$token) {
            return response()->json([
                'status' => 'error',
                'message' => 'Token not found'
            ], 404);
        }

        $token->delete();

        return response()->json([
            'status' => 'success',
            'message' => 'Token revoked successfully'
        ]);
    }

    /**
     * Revoke all tokens for the current user
     */
    public function revokeAll(Request $request)
    {
        $user = user();
        
        // Don't revoke the current token being used
        $currentToken = $request->user()->currentAccessToken();
        
        if ($request->has('keep_current') && $request->keep_current) {
            $user->tokens()->where('id', '!=', $currentToken->id)->delete();
            $message = 'All tokens revoked except current session';
        } else {
            $user->tokens()->delete();
            $message = 'All tokens revoked successfully';
        }

        return response()->json([
            'status' => 'success',
            'message' => $message
        ]);
    }

    /**
     * Get token statistics
     */
    public function stats()
    {
        $user = user();
        
        $totalTokens = $user->tokens()->count();
        $activeTokens = $user->tokens()
            ->where('expires_at', '>', now())
            ->orWhereNull('expires_at')
            ->count();
        $expiredTokens = $user->tokens()
            ->where('expires_at', '<=', now())
            ->count();
        $usedTokens = $user->tokens()
            ->whereNotNull('last_used_at')
            ->count();

        return response()->json([
            'status' => 'success',
            'data' => [
                'total' => $totalTokens,
                'active' => $activeTokens,
                'expired' => $expiredTokens,
                'used' => $usedTokens,
                'never_used' => $totalTokens - $usedTokens
            ]
        ]);
    }

    /**
     * Generate token for another user (Admin only)
     */
    public function generateForUser(Request $request)
    {
        // Check if user is admin
        if (!in_array('admin', user_roles())) {
            return response()->json([
                'status' => 'error',
                'message' => 'Unauthorized. Admin access required.'
            ], 403);
        }

        $request->validate([
            'user_id' => 'required|exists:users,id',
            'token_name' => 'required|string|max:255',
            'expires_in_days' => 'required|integer|min:1|max:365'
        ]);

        $user = User::findOrFail($request->user_id);
        $tokenName = $request->token_name;
        $expiresInDays = $request->expires_in_days;
        
        $expiry = now()->addDays($expiresInDays);
        $claims = [
            'exp' => (int)$expiry->getTimestamp(),
            'remember' => 1,
            'type' => 1
        ];

        $token = $user->createToken($tokenName, ['*'], $expiry, $claims);

        return response()->json([
            'status' => 'success',
            'message' => 'API token generated successfully for ' . $user->name,
            'data' => [
                'token' => $token->plainTextToken,
                'token_id' => $token->accessToken->id,
                'name' => $tokenName,
                'user' => [
                    'id' => $user->id,
                    'name' => $user->name,
                    'email' => $user->email
                ],
                'expires_at' => $expiry->format('Y-m-d H:i:s'),
                'expires_in_days' => $expiresInDays
            ]
        ]);
    }

    /**
     * Get all users for admin token generation
     */
    public function getUsers()
    {
        // Check if user is admin
        if (!in_array('admin', user_roles())) {
            return response()->json([
                'status' => 'error',
                'message' => 'Unauthorized. Admin access required.'
            ], 403);
        }

        $users = User::where('status', 'active')
            ->select('id', 'name', 'email')
            ->orderBy('name')
            ->get();

        return response()->json([
            'status' => 'success',
            'data' => $users
        ]);
    }
}
