<?php

namespace App\Http\Controllers;

use App\Models\GlobalSetting;
use Carbon\Carbon;
use App\Models\UserChat;
use App\Models\TaskHistory;
use App\Models\UserActivity;
use App\Models\ProjectTimeLog;
use App\Models\ProjectActivity;
use Illuminate\Support\Facades\App;
use App\Traits\UniversalSearchTrait;
use Illuminate\Support\Facades\Route;

class AccountBaseController extends Controller
{

    use  UniversalSearchTrait;

    /**
     * UserBaseController constructor.
     */
    public function __construct()
    {
        parent::__construct();

        if (!(app()->runningInConsole() || config('app.seeding'))) {
            $this->currentRouteName = request()->route()->getName();
        }

        $this->middleware(function ($request, $next) {

            // Keep this function at top
            $this->adminSpecific();

            // Call this function after adminSpecific
            $this->common();

            return $next($request);
        });
    }

    public function adminSpecific()
    {

        abort_403(!user()->admin_approval && request()->ajax());

        if (!user()->admin_approval && Route::currentRouteName() != 'account_unverified') {
            // send() is added to force redirect from here rather return to called function
            return redirect(route('account_unverified'))->send();
        }

        $this->adminTheme = admin_theme();
        $this->invoiceSetting = invoice_setting();
        $this->modules = user_modules();

        // Only query unread messages if messages module is available
        if (in_array('messages', $this->modules)) {
            $this->unreadMessagesCount = UserChat::where('to', auth()->id())
                ->whereRaw("message_seen = 'no'")
                ->where('company_id', auth()->user()->company_id)
                ->count();
        } else {
            $this->unreadMessagesCount = 0;
        }

        // Only query timelogs if the module is available and user has permission
        if (in_array('timelogs', $this->modules)) {
            $this->viewTimelogPermission = user()->permission('view_timelogs');

            if ($this->viewTimelogPermission && $this->viewTimelogPermission != 'none') {
                $activeTimerQuery = ProjectTimeLog::whereNull('end_time')
                    ->doesntHave('activeBreak')
                    ->join('users', 'users.id', '=', 'project_time_logs.user_id');

                if ($this->viewTimelogPermission != 'all' && manage_active_timelogs() != 'all') {
                    $activeTimerQuery->where('project_time_logs.user_id', auth()->id());
                }

                $this->activeTimerCount = $activeTimerQuery->count();
                $this->selfActiveTimer = ProjectTimeLog::selfActiveTimer();
            } else {
                $this->activeTimerCount = 0;
                $this->selfActiveTimer = null;
            }
        } else {
            $this->viewTimelogPermission = 'none';
            $this->activeTimerCount = 0;
            $this->selfActiveTimer = null;
        }

        $this->customLink = custom_link_setting();
    }

    public function common()
    {
        $this->fields = [];
        $this->languageSettings = language_setting();
        $this->pushSetting = push_setting();
        $this->smtpSetting = smtp_setting();
        $this->pusherSettings = pusher_settings();

        $user = user();
        
        // Set locale with null safety
        $userLocale = $user->locale ?? 'en';
        App::setLocale($userLocale);
        Carbon::setLocale($userLocale);
        
        // Set system locale with null safety
        $company = company();
        $companyLocale = $company ? $company->locale : 'en';
        setlocale(LC_TIME, $userLocale . '_' . mb_strtoupper($companyLocale));

        $this->user = $user;
        
        // Count unread notifications with null safety
        $this->unreadNotificationCount = $user ? $user->unreadNotifications()->count() : 0;
        
        // Get sticky notes with null safety
        $this->stickyNotes = $user->sticky ?? collect();

        $this->worksuitePlugins = worksuite_plugins();
        $this->checkListTotal = GlobalSetting::CHECKLIST_TOTAL;

        // Set theme based on user role
        $userRoles = user_roles();
        
        if (in_array('admin', $userRoles)) {
            $this->appTheme = admin_theme();
            $this->checkListCompleted = GlobalSetting::checkListCompleted();
        } elseif (in_array('client', $userRoles)) {
            $this->appTheme = client_theme();
            $this->checkListCompleted = 0; // Not applicable for clients
        } else {
            $this->appTheme = employee_theme();
            $this->checkListCompleted = 0; // Not applicable for employees
        }

        $this->sidebarUserPermissions = sidebar_user_perms();
    }

    public function logProjectActivity($projectId, $text)
    {
        $activity = new ProjectActivity();
        $activity->project_id = $projectId;
        $activity->activity = $text;
        $activity->save();
    }

    public function logUserActivity($userId, $text)
    {
        $activity = new UserActivity();
        $activity->user_id = $userId;
        $activity->activity = $text;
        $activity->save();
    }

    public function logTaskActivity($taskID, $userID, $text, $boardColumnId = null, $subTaskId = null)
    {
        $activity = new TaskHistory();
        $activity->task_id = $taskID;

        if (!is_null($subTaskId)) {
            $activity->sub_task_id = $subTaskId;
        }

        $activity->user_id = $userID;
        $activity->details = $text;

        if (!is_null($boardColumnId)) {
            $activity->board_column_id = $boardColumnId;
        }

        $activity->save();
    }

}


