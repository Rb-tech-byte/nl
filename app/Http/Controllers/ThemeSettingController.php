<?php

namespace App\Http\Controllers;

use App\Helper\Files;
use App\Helper\Reply;
use App\Http\Requests\UpdateThemeSetting;
use App\Models\GlobalSetting;
use App\Models\ThemeSetting;
use App\Models\LandingPageSetting;
use App\Models\FrontCustomPage;
use Illuminate\Http\Request;

class ThemeSettingController extends AccountBaseController
{

    public function __construct()
    {
        parent::__construct();
        $this->pageTitle = 'app.menu.themeSettings';
        $this->activeSettingMenu = 'theme_settings';
        $this->middleware(function ($request, $next) {
            abort_403(user()->permission('manage_theme_setting') !== 'all');
            return $next($request);
        });
    }

    public function index()
    {
        $themeSetting = ThemeSetting::get();
        // Group by panel for easy access in view
        $themes = $themeSetting->groupBy('panel');

        $this->adminTheme = $themes['admin'][0];
        $this->projectAdminTheme = $themes['project_admin'][0];
        $this->employeeTheme = $themes['employee'][0];
        $this->clientTheme = $themes['client'][0];
        $this->landingPageSetting = LandingPageSetting::first();
        $this->frontCustomPages = FrontCustomPage::get();

        // Pass available branding styles or other data if needed
        return view('theme-settings.index', $this->data);
    }

    public function store(UpdateThemeSetting $request)
    {
        // 1. Update Company/Global Settings (Logo, Colors, etc.)
        $this->updateCompanySettings($request);

        // 2. Update Panel Theme Settings (Admin, Employee, Client colors)
        $this->updatePanelThemes($request);

        // 3. Update Landing Page Settings
        $this->updateLandingPageSettings($request);

        // 4. Clear Cache and Session to ensure UI updates immediately
        $this->clearCache();

        return Reply::redirect(route('theme-settings.index'), __('messages.updateSuccess'));
    }

    private function updateCompanySettings($request)
    {
        $company = $this->company;

        // Branding Styles & Text
        $company->app_name = $request->app_name;
        $company->sidebar_logo_style = $request->sidebar_logo_style;
        $company->logo_background_color = $request->logo_background_color;
        $company->header_color = $request->global_header_color;
        $company->auth_theme = $request->auth_theme;
        $company->auth_theme_text = $request->auth_theme_text;

        // File Operations
        $this->processFile($request, 'logo', GlobalSetting::APP_LOGO_PATH, 400);
        $this->processFile($request, 'light_logo', GlobalSetting::APP_LOGO_PATH, 400);
        $this->processFile($request, 'favicon', 'favicon', 50);
        $this->processFile($request, 'login_background', 'login-background', null);

        $company->save();
    }

    private function processFile($request, $fieldName, $path, $width)
    {
        $company = $this->company;
        $deleteField = $fieldName . '_delete';
        $dbField = $fieldName; // matches database column name

        // Check for deletion request
        if ($request->has($deleteField) && $request->{$deleteField} == 'yes') {
            Files::deleteFile($company->{$dbField}, $path);
            $company->{$dbField} = null;
        }

        // Check for new file upload
        if ($request->hasFile($fieldName)) {
            // Delete old file if exists
            Files::deleteFile($company->{$dbField}, $path);
            
            // Upload new file
            // Note: Files::uploadLocalOrS3 handles null width gracefully if logic allows, 
            // but we pass named argument to be strict or array params if needed.
            // Based on checking Helper, it accepts ($file, $folder, $width = null).
            $company->{$dbField} = Files::uploadLocalOrS3($request->file($fieldName), $path, width: $width);
        }
    }

    private function updatePanelThemes($request)
    {
        // Admin
        $this->saveThemeForPanel('admin', $request->theme_settings[1], $request->primary_color[0]);
        // Employee
        $this->saveThemeForPanel('employee', $request->theme_settings[3], $request->primary_color[1]);
        // Client
        $this->saveThemeForPanel('client', $request->theme_settings[4], $request->primary_color[2]);
    }

    private function saveThemeForPanel($panel, $settings, $primaryColor)
    {
        $theme = ThemeSetting::where('panel', $panel)->first();
        if ($theme) {
            $theme->header_color = $primaryColor;
            $theme->sidebar_theme = $settings['sidebar_theme'] ?? 'dark'; // default to dark if missing
            $theme->save();
        }
    }

    private function updateLandingPageSettings($request)
    {
        $landingPage = LandingPageSetting::first();
        if (!$landingPage) {
            $landingPage = new LandingPageSetting();
        }

        $landingPage->hero_heading = $request->hero_heading;
        $landingPage->hero_text = $request->hero_text;
        $landingPage->hero_button_text = $request->hero_button_text;
        $landingPage->hero_button_link = $request->hero_button_link;
        
        $landingPage->save();
    }

    public function createPage()
    {
        return view('theme-settings.ajax.create_page');
    }

    public function storePage(Request $request)
    {
        $request->validate([
            'title' => 'required',
            'slug' => 'required|unique:front_custom_pages,slug',
        ]);

        $page = new FrontCustomPage();
        $page->title = $request->title;
        $page->slug = $request->slug;
        $page->content = $request->content;
        $page->seo_title = $request->seo_title;
        $page->seo_description = $request->seo_description;
        $page->video_embed = $request->video_embed;
        $page->template = $request->template ?? 'default';

        if ($request->hasFile('header_image')) {
            $page->header_image = Files::uploadLocalOrS3($request->header_image, 'front-pages');
        }

        $page->save();

        return Reply::success(__('messages.recordSaved'));
    }

    public function editPage($id)
    {
        $this->page = FrontCustomPage::findOrFail($id);
        return view('theme-settings.ajax.edit_page', $this->data);
    }

    public function updatePage(Request $request, $id)
    {
        $request->validate([
            'title' => 'required',
            'slug' => 'required|unique:front_custom_pages,slug,'.$id,
        ]);

        $page = FrontCustomPage::findOrFail($id);
        $page->title = $request->title;
        $page->slug = $request->slug;
        $page->content = $request->content;
        $page->seo_title = $request->seo_title;
        $page->seo_description = $request->seo_description;
        $page->video_embed = $request->video_embed;
        $page->template = $request->template ?? 'default';

        if ($request->hasFile('header_image')) {
             Files::deleteFile($page->header_image, 'front-pages');
             $page->header_image = Files::uploadLocalOrS3($request->header_image, 'front-pages');
        }

        $page->save();

        return Reply::success(__('messages.updateSuccess'));
    }

    public function deletePage($id)
    {
        $page = FrontCustomPage::findOrFail($id);
        Files::deleteFile($page->header_image, 'front-pages');
        $page->delete();
        return Reply::success(__('messages.deleteSuccess'));
    }

    private function clearCache()
    {
        session()->forget(['admin_theme', 'employee_theme', 'client_theme', 'company', 'companyOrGlobalSetting', 'user.company']);
        cache()->forget('global_setting');
    }
}
