<?php

namespace App\Actions\Project;

use App\DataTransferObjects\ProjectDTO;
use App\Models\Project;
use App\Models\ProjectStatusSetting;
use App\Models\ProjectDepartment;
use App\Models\ProjectTemplate;
use App\Models\ProjectMilestone;
use App\Models\Task;
use App\Models\TaskUser;
use App\Models\User;
use App\Models\ProjectActivity;
use App\Traits\ProjectProgress;
use App\Traits\EmployeeActivityTrait;
use App\Traits\UniversalSearchTrait;
use Illuminate\Support\Facades\DB;

class CreateProjectAction
{
    use ProjectProgress, EmployeeActivityTrait, UniversalSearchTrait;

    private $duplicationService;

    public function __construct(\App\Services\ProjectDuplicationService $duplicationService)
    {
         $this->duplicationService = $duplicationService;
    }

    private function logProjectActivity($projectId, $text)
    {
        $activity = new ProjectActivity();
        $activity->project_id = $projectId;
        $activity->activity = $text;
        $activity->save();
    }

    public function execute(ProjectDTO $dto): Project
    {
        return DB::transaction(function () use ($dto) {
            $project = new Project();
            $project->project_name = $dto->project_name;
            $project->project_short_code = $dto->project_code;
            $project->start_date = $dto->start_date;
            $project->deadline = $dto->deadline;
            $project->client_id = $dto->client_id;
            $project->public_gantt_chart = $dto->public_gantt_chart;
            $project->public_taskboard = $dto->public_taskboard;
            $project->need_approval_by_admin = $dto->need_approval_by_admin;
            $project->public = $dto->public ? 1 : 0;

            if (!is_null($dto->duplicateProjectID)) {
                $this->handleDuplicateProject($project, $dto->duplicateProjectID);
            } else {
                $this->handleNewProject($project, $dto);
            }

            $project->save();

            if (!empty($dto->project_labels)) {
                $project->labels()->sync($dto->project_labels);
            }

            // Calculation Logic
            if ($dto->calculate_task_progress == 'project_deadline') {
                $project->calculate_task_progress = 'project_deadline';
                $project->completion_percent = $this->calculateProjectProgressByDeadline($project->id);
                
                if($project->completion_percent >= 100){
                    $project->status = 'finished';
                } else if($project->completion_percent < 100 && $dto->status == 'finished'){
                    $project->status = 'in progress';
                } else {
                    $project->status = $dto->status;
                }
                $project->save();
            }

            // Teams
            if (!empty($dto->team_id)) {
                foreach ($dto->team_id as $team) {
                    ProjectDepartment::create([
                        'project_id' => $project->id,
                        'team_id' => $team
                    ]);
                }
            }

            // Note
            if (!empty($dto->notes)) {
                $project->notes()->create([
                    'title' => 'Note',
                    'details' => $dto->notes,
                    'client_id' => $dto->client_id,
                ]);
            }

            $this->logSearchEntry($project->id, $project->project_name, 'projects.show', 'project');
            $this->logProjectActivity($project->id, 'messages.addedAsNewProject');

            // Template Logic
            if ($dto->template_id) {
                $this->applyTemplate($project, $dto->template_id, $dto->start_date, $dto->deadline);
            }

            // Duplication Logic
            if (!is_null($dto->duplicateProjectID)) {
                $this->duplicationService->duplicate($project, $dto);
            }

            // Custom Fields
            if ($dto->custom_fields_data) {
                $project->updateCustomFieldData($dto->custom_fields_data);
            }

            return $project;
        });
    }

    private function handleDuplicateProject(Project $project, int $duplicateID): void
    {
        $duplicateProject = Project::findOrFail($duplicateID);

        $project->project_summary = trim_editor($duplicateProject->project_summary);
        $project->category_id = $duplicateProject->category_id;
        $project->client_view_task = $duplicateProject->client_view_task;
        $project->allow_client_notification = $duplicateProject->allow_client_notification;
        $project->manual_timelog = $duplicateProject->manual_timelog;
        $project->team_id = $duplicateProject->team_id;
        $project->status = 'not started';
        $project->project_budget = $duplicateProject->project_budget;
        $project->currency_id = $duplicateProject->currency_id;
        $project->hours_allocated = $duplicateProject->hours_allocated;
        $project->calculate_task_progress = $duplicateProject->calculate_task_progress;
        $project->notes = trim_editor($duplicateProject->notes);
    }

    private function handleNewProject(Project $project, ProjectDTO $dto): void
    {
        $project->project_summary = $dto->project_summary;
        $project->category_id = $dto->category_id;
        $project->client_view_task = $dto->client_view_task;
        $project->allow_client_notification = $dto->allow_client_notification;
        $project->manual_timelog = $dto->manual_timelog;
        $project->project_budget = $dto->project_budget;
        $project->currency_id = $dto->currency_id;
        $project->hours_allocated = $dto->hours_allocated;

        $defaultsStatus = ProjectStatusSetting::where('default_status', 1)->get();
        foreach ($defaultsStatus as $default) {
            $project->status = $default->status_name;
        }

        $project->miro_board_id = $dto->miro_board_id;
        $project->client_access = $dto->client_access ? 1 : 0;
        $project->enable_miroboard = $dto->enable_miroboard ? 1 : 0;
        $project->calculate_task_progress = $dto->calculate_task_progress;
        $project->notes = $dto->notes;
    }

    private function applyTemplate(Project $project, int $templateId, ?string $startDate, ?string $deadline): void
    {
        $template = ProjectTemplate::with(['projectMembers', 'milestones', 'tasks', 'tasks.subtasks', 'tasks.usersMany'])->findOrFail($templateId);
        $counter = 1;
        $milestoneArray = [];

        foreach ($template->milestones as $milestone) {
            $projectMilestone = new ProjectMilestone();
            $projectMilestone->project_id = $project->id;
            $projectMilestone->milestone_title = $milestone->milestone_title;
            $projectMilestone->summary = $milestone->summary;
            $projectMilestone->cost = $milestone->cost;
            $projectMilestone->currency_id = $milestone->currency_id;
            $projectMilestone->status = $milestone->status;
            $projectMilestone->add_to_budget = 'no';
            $projectMilestone->start_date = $milestone->start_date;
            $projectMilestone->end_date = $milestone->end_date;
            $projectMilestone->save();

            $milestoneArray[$milestone->id] = $projectMilestone->id;
        }

        foreach ($template->tasks as $task) {
            $projectTask = new Task();
            $projectTask->project_id = $project->id;
            $projectTask->heading = $task->heading;
            $projectTask->milestone_id = $milestoneArray[$task->milestone_id] ?? null;
            $projectTask->task_category_id = $task->project_template_task_category_id;
            $projectTask->description = trim_editor($task->description);
            $projectTask->start_date = $startDate;
            $projectTask->due_date = $deadline;
            $projectTask->priority = $task->priority;

            if(!empty($project->project_short_code)){
                $projectTask->task_short_code = $project->project_short_code . '-' . $counter;
            } else {
                $projectTask->task_short_code = $counter;
            }
            $projectTask->is_private = 0;
            $projectTask->save();

            $taskLabels = explode(",", $task->task_labels);
            if (!empty($taskLabels) && count($taskLabels) > 0 && !in_array('', $taskLabels)) {
                $projectTask->labels()->sync($taskLabels);
            }

            $taskUsers = [];
            foreach ($task->usersMany as $value) {
                $taskUsers[] = [
                    'user_id' => $value->id,
                    'task_id' => $projectTask->id,
                    'created_at' => now(),
                    'updated_at' => now()
                ];
            }
            if (!empty($taskUsers)) {
                TaskUser::insert($taskUsers);
            }

            foreach ($task->subtasks as $value) {
                $projectTask->subtasks()->create(['title' => $value->title]);
            }

            $counter++;
        }
    }
}
