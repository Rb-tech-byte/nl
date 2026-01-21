<?php

namespace App\Actions\Project;

use App\DataTransferObjects\ProjectDTO;
use App\Models\Project;
use App\Models\User;
use App\Models\ProjectContact;
use App\Models\ClientContact;
use App\Traits\ProjectProgress;
use App\Traits\EmployeeActivityTrait;
use Illuminate\Support\Facades\DB;
use App\Models\ProjectDepartment;

class UpdateProjectAction
{
    use ProjectProgress, EmployeeActivityTrait;

    public function execute(Project $project, ProjectDTO $dto): Project
    {
        return DB::transaction(function () use ($project, $dto) {
            $project->project_name = $dto->project_name;
            $project->project_short_code = $dto->project_code;
            $project->project_summary = $dto->project_summary;
            $project->start_date = $dto->start_date;
            
            if (!$dto->without_deadline) {
                $project->deadline = $dto->deadline;
            } else {
                $project->deadline = null;
            }

            if ($dto->notes) {
                $project->notes = $dto->notes;
            }

            if ($dto->category_id) {
                $project->category_id = $dto->category_id;
            }

            $project->client_view_task = $dto->client_view_task;
            $project->allow_client_notification = $dto->allow_client_notification;
            $project->manual_timelog = $dto->manual_timelog;
            $project->client_id = $dto->client_id;

            // Calculation Logic
            if ($dto->calculate_task_progress == 'task_completion') {
                $project->calculate_task_progress = 'task_completion';
                $project->completion_percent = $this->calculateProjectProgress($project->id, 'true');
            } elseif ($dto->calculate_task_progress == 'project_total_time') {
                $project->calculate_task_progress = 'project_total_time';
                $project->completion_percent = $this->calculateProjectProgressByTime($project->id);
            } elseif ($dto->calculate_task_progress == 'project_deadline') {
                $project->calculate_task_progress = 'project_deadline';
                $project->completion_percent = $this->calculateProjectProgressByDeadline($project->id);
            } else {
                $project->calculate_task_progress = 'manual';
                $project->completion_percent = $dto->completion_percent;
            }

            // Status Logic based on progress
            if ($project->completion_percent >= 100) {
                 $project->status = 'finished';
            } elseif ($project->completion_percent < 100 && $dto->status == 'finished') {
                 $project->status = 'in progress';
            } else {
                 $project->status = $dto->status;
            }

            $project->project_budget = $dto->project_budget;
            $project->currency_id = $dto->currency_id;
            $project->hours_allocated = $dto->hours_allocated;
            $project->miro_board_id = $dto->miro_board_id;

            // Recalculate if dirty logic (reproduced from controller)
            if ($project->calculate_task_progress == 'project_total_time' && $project->isDirty('hours_allocated')) {
                $project->completion_percent = $this->calculateProjectProgressByTime($project->id);
            }
            if ($project->calculate_task_progress == 'project_deadline' && $project->isDirty('deadline')) {
                $project->completion_percent = $this->calculateProjectProgressByDeadline($project->id);
            }

            $project->client_access = ($dto->enable_miroboard && $dto->client_access) ? 1 : 0;
            $project->enable_miroboard = $dto->enable_miroboard ? 1 : 0;
            
            if ($dto->public) {
                $project->public = 1;
            } else {
                // If explicit private flag or logic from controller. 
                // Controller logic: if request->private, public = 0.
                // DTO has public boolean.
                // We assume if DTO public is false, it's private.
                $project->public = 0;
            }

            $project->public_gantt_chart = $dto->public_gantt_chart;
            $project->public_taskboard = $dto->public_taskboard;
            $project->need_approval_by_admin = $dto->need_approval_by_admin;

            $project->save();

            // Relationships
            if ($dto->member_id) {
                $project->projectMembers()->sync($dto->member_id);
            } elseif ($dto->member_id === []) { // Explicit empty array
                $project->projectMembers()->detach();
            }

             if ($dto->project_labels) {
                $project->labels()->sync($dto->project_labels);
            }

            if ($dto->team_id) {
                $project->projectDepartments()->sync($dto->team_id);
            }

            if ($dto->custom_fields_data) {
                $project->updateCustomFieldData($dto->custom_fields_data);
            }

            return $project;
        });
    }
}
