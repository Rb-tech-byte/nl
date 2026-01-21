<?php

namespace Modules\Recruit\Listeners;

use Notification;
use App\Models\User;
use Modules\Recruit\Events\NewJobApplicationEvent;
use Modules\Recruit\Notifications\NewJobApplication;
use Modules\Recruit\Notifications\AdminNewJobApplication;

class NewJobApplicationListener
{

    /**
     * Create the event listener.
     *
     * @return void
     */
    public function __construct()
    {
        //
    }

    /**
     * Handle the event.
     *
     * @param object $event
     * @return void
     */
    public function handle(NewJobApplicationEvent $event)
    {
        $companyId = $event->jobApplication->company->id;
        $companyAdmins = User::allAdmins($companyId)->pluck('id')->toArray();
        
        // Check if job has a recruiter assigned
        if ($event->jobApplication->job && $event->jobApplication->job->recruiter_id) {
            $recruiterId = $event->jobApplication->job->recruiter_id;

            if (in_array($recruiterId, $companyAdmins)) {
                Notification::send(User::allAdmins($companyId), new AdminNewJobApplication($event->jobApplication));
            } else {
                Notification::send($event->jobApplication->job->recruiter, new NewJobApplication($event->jobApplication));
            }
        } else {
            // No recruiter assigned, notify all admins
            Notification::send(User::allAdmins($companyId), new AdminNewJobApplication($event->jobApplication));
        }
    }


}
