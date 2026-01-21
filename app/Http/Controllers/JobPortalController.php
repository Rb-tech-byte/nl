<?php

namespace App\Http\Controllers;

use App\Models\Company;
use App\Models\Team;
use App\Scopes\CompanyScope;
use Illuminate\Support\Facades\DB;
use Modules\Recruit\Entities\RecruitJob;
use Modules\Recruit\Entities\RecruitJobAddress;
use Modules\Recruit\Entities\RecruitJobCategory;
use Modules\Recruit\Entities\RecruitJobType;
use Modules\Recruit\Entities\RecruitSetting;
use Modules\Recruit\Entities\RecruitWorkExperience;

class JobPortalController extends Controller
{
    public function __construct()
    {
        parent::__construct();
    }

    public function index()
    {
        // Use the default company (ID 1) or first company found.
        $this->company = Company::withoutGlobalScope(CompanyScope::class)->firstOrFail();

        // Ensure Career Site is enabled for this company
        $careerSite = RecruitSetting::where('company_id', $this->company->id)->first();
        if (!$careerSite || $careerSite->career_site != 'yes') {
            abort(404, 'Career Site not enabled');
        }

        $this->departments = Team::where('company_id', '=', $this->company->id)->get();
        $this->jobTypes = RecruitJobType::where('company_id', '=', $this->company->id)->get();
        $this->jobCategories = RecruitJobCategory::where('company_id', '=', $this->company->id)->get();
        $this->workExperiences = RecruitWorkExperience::where('company_id', '=', $this->company->id)->get();
        $this->setting = RecruitSetting::withoutGlobalScope(CompanyScope::class)->where('company_id', $this->company->id)->first();
        
        $this->jobs = RecruitJob::with('team', 'skills.skill', 'address')
            ->where('status', 'open')
            ->where('remaining_openings', '>', 0)
            ->withoutGlobalScope(CompanyScope::class)
            ->where('company_id', $this->company->id)->get();

        $this->locations = RecruitJobAddress::with('jobs', 'job.team', 'job.company', 'job.jobType', 'location')->whereHas('jobs', function ($q) {
            $q->withoutGlobalScope(CompanyScope::class)
                ->where('company_id', $this->company->id)
                ->where('status', '=', 'open')
                ->where('remaining_openings', '>', 0)
                ->where(
                    function ($query) {
                        return $query
                            ->where(DB::raw('DATE(`end_date`)'), '>=', now()->format('Y-m-d'))
                            ->orWhere('end_date', '=', null);
                    });
        })->get();

        $this->firstJob = RecruitJob::with(['address', 'team', 'skills.skill'])->whereHas('address', function ($q) {
            $q->withoutGlobalScope(CompanyScope::class)
                ->where('status', '=', 'open')
                ->where('company_id', $this->company->id)
                ->where('remaining_openings', '>', 0)
                ->where(
                    function ($query) {
                        return $query
                            ->where(DB::raw('DATE(`end_date`)'), '>=', now()->format('Y-m-d'))
                            ->orWhere('end_date', '=', null);
                    });
        })->first();

        // Safely handle null messageforAdmin if view expects it
        $this->messageforAdmin = null;

        $this->department = Team::all();
        $this->companyName = $this->firstJob ? $this->firstJob->company->company_name : '';

        return view('recruit::front.job-openings', $this->data);
    }
}
