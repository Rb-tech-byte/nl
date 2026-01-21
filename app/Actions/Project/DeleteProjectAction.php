<?php

namespace App\Actions\Project;

use App\Models\Project;
use App\Models\ProjectFile;
use App\Models\Invoice;
use App\Models\Payment;
use App\Helper\Files;
use Illuminate\Support\Facades\DB;

class DeleteProjectAction
{
    public function execute(Project $project, bool $forceDelete = false): void
    {
        DB::transaction(function () use ($project, $forceDelete) {
            
            // Delete Files (physical)
            Files::deleteDirectory(ProjectFile::FILE_PATH . '/' . $project->id);

            // Unlink Invoices and Payments
            Invoice::where('project_id', $project->id)->update(['project_id' => null]);
            Payment::where('project_id', $project->id)->update(['project_id' => null]);

            if ($forceDelete) {
                $project->forceDelete();
            } else {
                // Controller uses destroy() which usually does soft delete if trait exists, or force if not.
                // Project uses SoftDeletes? Controller code uses Project::withTrashed() so yes.
                // Controller destroy method uses $project->forceDelete().
                $project->forceDelete();
            }
        });
    }
}
