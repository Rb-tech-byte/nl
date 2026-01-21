<?php
require 'vendor/autoload.php';

if (class_exists('Tanmuhittin\LaravelGoogleTranslate\LaravelGoogleTranslateServiceProvider')) {
    echo "SUCCESS: Class found!\n";
} else {
    echo "ERROR: Class NOT found\n";
    echo "Trying to load manually...\n";
    
    $file = 'vendor/tanmuhittin/laravel-google-translate/src/LaravelGoogleTranslateServiceProvider.php';
    if (file_exists($file)) {
        echo "File exists: $file\n";
    } else {
        echo "File does NOT exist: $file\n";
    }
}
