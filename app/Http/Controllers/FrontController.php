<?php

namespace App\Http\Controllers;

use App\Models\LandingPageSetting;
use App\Models\FrontCustomPage;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\View;

class FrontController extends Controller
{
    public function __construct()
    {
        parent::__construct();
        
        $this->middleware(function ($request, $next) {
            // Check if table exists to avoid errors during migration/setup
            try {
                $frontMenu = \Illuminate\Support\Facades\Cache::remember('front_menu', 3600, function () {
                    return FrontCustomPage::where('status', true)->get();
                });
                View::share('frontMenu', $frontMenu);
            } catch (\Exception $e) {
                // Table might not exist yet
            }
            return $next($request);
        });
    }

    public function index()
    {
        $landingPageSetting = LandingPageSetting::first();
        $services = \App\Models\ServicePage::homepage()->orderBy('order')->get();
        $objectives = \App\Models\Objective::homepage()->orderBy('order')->get();
        
        return view('front.home', compact('landingPageSetting', 'services', 'objectives'));
    }

    public function page($slug)
    {
        $page = FrontCustomPage::where('slug', $slug)->where('status', true)->firstOrFail();
        $landingPageSetting = LandingPageSetting::first();
        
        return view('front.custom_page', compact('page', 'landingPageSetting'));
    }

    public function service($slug)
    {
        $service = \App\Models\ServicePage::where('slug', $slug)->where('is_active', true)->firstOrFail();
        $landingPageSetting = LandingPageSetting::first();
        $allServices = \App\Models\ServicePage::active()->orderBy('order')->get();
        
        return view('front.service_detail', compact('service', 'landingPageSetting', 'allServices'));
    }

    public function objective($slug)
    {
        $objective = \App\Models\Objective::where('slug', $slug)->where('is_active', true)->firstOrFail();
        $landingPageSetting = LandingPageSetting::first();
        $allObjectives = \App\Models\Objective::active()->orderBy('order')->get();
        
        return view('front.objective_detail', compact('objective', 'landingPageSetting', 'allObjectives'));
    }
}
