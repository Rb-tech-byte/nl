<?php

namespace Modules\Recruit\Http\Controllers;

use App\Helper\Reply;
use App\Http\Controllers\AccountBaseController;
use Modules\Recruit\Entities\RecruitJob;
use Modules\Recruit\Entities\RecruitJobApplication;
use Modules\Recruit\Entities\RecruitInterviewSchedule;
use Modules\Recruit\Entities\RecruitJobOfferLetter;
use Modules\Recruit\Entities\RecruitApplicationStatus;
use Modules\Recruit\DataTables\ClientJobApplicationsDataTable;
use Modules\Recruit\DataTables\ClientInterviewScheduleDataTable;
use Modules\Recruit\DataTables\ClientOfferLettersDataTable;
use Illuminate\Http\Request;

class ClientJobController extends AccountBaseController
{
    public function __construct()
    {
        parent::__construct();
        $this->pageTitle = 'recruit::app.menu.job';
        $this->middleware(function ($request, $next) {
            abort_403(!in_array('client', user_roles()));
            return $next($request);
        });
    }

    /**
     * Display list of open jobs
     */
    public function index()
    {
        $this->pageTitle = __('recruit::app.menu.jobOpenings');
        
        $this->openJobs = RecruitJob::with(['team', 'jobType', 'workExperience', 'address'])
            ->where('status', 'open')
            ->where('remaining_openings', '>', 0)
            ->where('company_id', company()->id)
            ->whereDate('end_date', '>=', now())
            ->orWhereNull('end_date')
            ->latest()
            ->get();

        $this->totalOpenings = $this->openJobs->sum('total_openings');
        $this->totalPositions = $this->openJobs->count();

        // Get list of job IDs the user has already applied to
        $this->appliedJobIds = RecruitJobApplication::where('email', user()->email)
            ->where('company_id', company()->id)
            ->pluck('recruit_job_id')
            ->toArray();

        return view('recruit::client.jobs.index', $this->data);
    }

    /**
     * Show job details
     */
    public function show($id)
    {
        $this->job = RecruitJob::with(['team', 'jobType', 'workExperience', 'skills.skill', 'address', 'currency'])
            ->where('company_id', company()->id)
            ->findOrFail($id);

        $this->pageTitle = $this->job->title;

        // Check if user has already applied to this job
        $this->hasApplied = RecruitJobApplication::where('email', user()->email)
            ->where('company_id', company()->id)
            ->where('recruit_job_id', $id)
            ->exists();

        return view('recruit::client.jobs.show', $this->data);
    }

    /**
     * Display client's job applications
     */
    public function myApplications(ClientJobApplicationsDataTable $dataTable)
    {
        $this->pageTitle = __('recruit::modules.client.myApplications');
        
        // Get application statistics
        $this->totalApplications = RecruitJobApplication::where('email', user()->email)
            ->where('company_id', company()->id)
            ->count();

        $this->applicationsByStatus = RecruitJobApplication::where('email', user()->email)
            ->where('company_id', company()->id)
            ->selectRaw('recruit_application_status_id, count(*) as count')
            ->groupBy('recruit_application_status_id')
            ->with('applicationStatus')
            ->get();

        return $dataTable->render('recruit::client.applications.index', $this->data);
    }

    /**
     * Show application details
     */
    public function showApplication($id)
    {
        $this->application = RecruitJobApplication::with([
            'job', 
            'applicationStatus', 
            'files', 
            'skills.skill',
            'location'
        ])
            ->where('email', user()->email)
            ->where('company_id', company()->id)
            ->findOrFail($id);

        $this->pageTitle = __('recruit::modules.jobApplication.applicationDetails');

        return view('recruit::client.applications.show', $this->data);
    }

    /**
     * Display client's interview schedules
     */
    public function myInterviews(ClientInterviewScheduleDataTable $dataTable)
    {
        $this->pageTitle = __('recruit::app.menu.interviewSchedule');
        
        // Get interview statistics
        $applicationIds = RecruitJobApplication::where('email', user()->email)
            ->where('company_id', company()->id)
            ->pluck('id');

        $this->upcomingInterviews = RecruitInterviewSchedule::whereIn('recruit_job_application_id', $applicationIds)
            ->where('interview_date_time', '>=', now())
            ->count();

        $this->completedInterviews = RecruitInterviewSchedule::whereIn('recruit_job_application_id', $applicationIds)
            ->where('interview_date_time', '<', now())
            ->count();

        return $dataTable->render('recruit::client.interviews.index', $this->data);
    }

    /**
     * Show interview details
     */
    public function showInterview($id)
    {
        $applicationIds = RecruitJobApplication::where('email', user()->email)
            ->where('company_id', company()->id)
            ->pluck('id');

        $this->interview = RecruitInterviewSchedule::with([
            'jobApplication.job',
            'stage',
            'employees'
        ])
            ->whereIn('recruit_job_application_id', $applicationIds)
            ->findOrFail($id);

        $this->pageTitle = __('recruit::modules.interviewSchedule.interviewDetails');

        return view('recruit::client.interviews.show', $this->data);
    }

    /**
     * Display client's offer letters
     */
    public function myOffers(ClientOfferLettersDataTable $dataTable)
    {
        $this->pageTitle = __('recruit::app.menu.offerletter');
        
        $applicationIds = RecruitJobApplication::where('email', user()->email)
            ->where('company_id', company()->id)
            ->pluck('id');

        // Get offer statistics
        $this->totalOffers = RecruitJobOfferLetter::whereIn('recruit_job_application_id', $applicationIds)
            ->count();

        $this->pendingOffers = RecruitJobOfferLetter::whereIn('recruit_job_application_id', $applicationIds)
            ->where('status', 'pending')
            ->count();

        $this->acceptedOffers = RecruitJobOfferLetter::whereIn('recruit_job_application_id', $applicationIds)
            ->where('status', 'accept')
            ->count();

        return $dataTable->render('recruit::client.offers.index', $this->data);
    }

    /**
     * Show offer letter details
     */
    public function showOffer($id)
    {
        $applicationIds = RecruitJobApplication::where('email', user()->email)
            ->where('company_id', company()->id)
            ->pluck('id');

        $this->offer = RecruitJobOfferLetter::with([
            'jobApplication.job',
            'job.currency'
        ])
            ->whereIn('recruit_job_application_id', $applicationIds)
            ->findOrFail($id);

        $this->pageTitle = __('recruit::modules.offerletter.offerDetails');

        return view('recruit::client.offers.show', $this->data);
    }

    /**
     * Get application status overview
     */
    public function applicationStatus()
    {
        $statuses = RecruitApplicationStatus::where('company_id', company()->id)->get();
        
        $data = [];
        foreach ($statuses as $status) {
            $count = RecruitJobApplication::where('email', user()->email)
                ->where('company_id', company()->id)
                ->where('recruit_application_status_id', $status->id)
                ->count();
            
            if ($count > 0) {
                $data[] = [
                    'status' => $status->status,
                    'color' => $status->color,
                    'count' => $count
                ];
            }
        }

        return Reply::dataOnly(['status' => 'success', 'data' => $data]);
    }

    /**
     * Withdraw application
     */
    public function withdrawApplication(Request $request, $id)
    {
        $application = RecruitJobApplication::where('email', user()->email)
            ->where('company_id', company()->id)
            ->findOrFail($id);

        // Find or create "Withdrawn" status
        $withdrawnStatus = RecruitApplicationStatus::where('company_id', company()->id)
            ->where('status', 'Withdrawn')
            ->first();

        if (!$withdrawnStatus) {
            $withdrawnStatus = RecruitApplicationStatus::create([
                'company_id' => company()->id,
                'status' => 'Withdrawn',
                'color' => '#6c757d'
            ]);
        }

        $application->recruit_application_status_id = $withdrawnStatus->id;
        $application->save();

        return Reply::success(__('recruit::messages.updateSuccess'));
    }

    /**
     * Confirm interview attendance
     */
    public function confirmInterview(Request $request, $id)
    {
        $applicationIds = RecruitJobApplication::where('email', user()->email)
            ->where('company_id', company()->id)
            ->pluck('id');

        $interview = RecruitInterviewSchedule::whereIn('recruit_job_application_id', $applicationIds)
            ->findOrFail($id);

        // You can add a confirmation field to the interview schedule table
        // For now, we'll just return success
        return Reply::success(__('recruit::messages.updateSuccess'));
    }
}
