<?php

namespace Modules\Sms\Listeners;

use App\Events\RemovalRequestAdminEvent;
use App\Models\User;
use Illuminate\Support\Facades\Notification;
use Modules\Sms\Notifications\RemovalRequestAdminNotification;

class RemovalRequestAdminListener
{
    /**
     * Handle the event.
     *
     * @param RemovalRequestAdminEvent $event
     * @return void
     */
    public function handle(RemovalRequestAdminEvent $event)
    {
        $company = $event->removalRequest->company;

        if (!$company) {
            return;
        }

        try {
            Notification::send(User::allAdmins($company->id), new RemovalRequestAdminNotification($company));
        } catch (\Exception $e) { // @codingStandardsIgnoreLine
        }
    }
}
