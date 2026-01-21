<?php

return [
    /*
    |--------------------------------------------------------------------------
    | Pesapal Consumer Key
    |--------------------------------------------------------------------------
    |
    | Your Pesapal consumer key from the Pesapal dashboard
    |
    */
    'consumer_key' => env('PESAPAL_CONSUMER_KEY', ''),

    /*
    |--------------------------------------------------------------------------
    | Pesapal Consumer Secret
    |--------------------------------------------------------------------------
    |
    | Your Pesapal consumer secret from the Pesapal dashboard
    |
    */
    'consumer_secret' => env('PESAPAL_CONSUMER_SECRET', ''),

    /*
    |--------------------------------------------------------------------------
    | Pesapal Environment
    |--------------------------------------------------------------------------
    |
    | The environment to use: 'sandbox' for testing or 'live' for production
    |
    */
    'environment' => env('PESAPAL_ENVIRONMENT', 'sandbox'),

    /*
    |--------------------------------------------------------------------------
    | Callback URL
    |--------------------------------------------------------------------------
    |
    | The URL where Pesapal will redirect users after payment
    |
    */
    'callback_url' => env('PESAPAL_CALLBACK_URL', env('APP_URL') . '/payment/pesapal/callback'),

    /*
    |--------------------------------------------------------------------------
    | IPN URL
    |--------------------------------------------------------------------------
    |
    | The URL where Pesapal will send instant payment notifications
    |
    */
    'ipn_url' => env('PESAPAL_IPN_URL', env('APP_URL') . '/payment/pesapal/ipn'),

    /*
    |--------------------------------------------------------------------------
    | IPN ID
    |--------------------------------------------------------------------------
    |
    | The IPN ID received after registering your IPN URL with Pesapal
    | You need to register your IPN URL first and save the ID here
    |
    */
    'ipn_id' => env('PESAPAL_IPN_ID', ''),

    /*
    |--------------------------------------------------------------------------
    | Currency
    |--------------------------------------------------------------------------
    |
    | Default currency for payments
    |
    */
    'currency' => env('PESAPAL_CURRENCY', 'TZS'),

    /*
    |--------------------------------------------------------------------------
    | Bank Details for Offline Payments
    |--------------------------------------------------------------------------
    |
    | Bank account details to display for offline payments
    |
    */
    'offline_payment' => [
        'bank_name' => env('BANK_NAME', 'CRDB Bank'),
        'account_number' => env('ACCOUNT_NUMBER', ''),
        'account_name' => env('ACCOUNT_NAME', 'Wolinet Tech Ltd'),
        'swift_code' => env('SWIFT_CODE', ''),
        'branch' => env('BANK_BRANCH', ''),
        
        'mobile_money' => [
            'provider' => env('MOBILE_MONEY_PROVIDER', 'M-Pesa'),
            'number' => env('MOBILE_MONEY_NUMBER', ''),
            'name' => env('MOBILE_MONEY_NAME', 'Wolinet Tech'),
        ],
    ],
];
