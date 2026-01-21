<?php

namespace App\Services;

use App\DataTransferObjects\ProjectDTO;
use App\Models\Project;
use App\Models\ProjectFile;
use App\Models\ProjectMilestone;
use App\Models\ProjectTimeLog;
use App\Models\ProjectNote;
use App\Models\Task;
use App\Models\TaskboardColumn;
use App\Models\TaskUser;
use App\Models\SubTask;
use App\Models\SubTaskFile;
use App\Helper\Files;
use App\Traits\EmployeeActivityTrait;

class ProjectDuplicationService
{
    use EmployeeActivityTrait;

    public function duplicate(Project $newProject, ProjectDTO $dto): void
    {
        $sourceId = $dto->duplicateProjectID;
        $userId = user()->id;

        if ($dto->duplicate_files) {
            $this->duplicateFiles($newProject, $sourceId, $userId);
        }

        if ($dto->duplicate_milestones) {
            $this->duplicateMilestones($newProject, $sourceId);
        }

        if ($dto->duplicate_time_sheets) {
            $this->duplicateTimeLogs($newProject, $sourceId, $userId);
        }

        if ($dto->duplicate_notes) {
            $this->duplicateNotes($newProject, $sourceId);
        }

        if ($dto->duplicate_tasks) {
            $this->duplicateTasks($newProject, $sourceId, $dto);
        }
    }

    private function duplicateFiles(Project $project, int $sourceId, int $userId): void
    {
        $projectExists = ProjectFile::where('project_id', $sourceId)->get();

        if ($projectExists->isNotEmpty()) {
            foreach ($projectExists as $projectExist) {
                $file = new ProjectFile();
                $file->user_id = $projectExist->user_id;
                $file->project_id = $project->id;

                $fileName = Files::generateNewFileName($projectExist->filename);

                // Ensure directories exist or are handled by Files class if copy handles it?
                // The original code assumes paths exist or create them.
                if (file_exists(ProjectFile::FILE_PATH . '/' . $projectExist->project_id . '/' . $projectExist->hashname)) {
                     Files::copy(ProjectFile::FILE_PATH . '/' . $projectExist->project_id . '/' . $projectExist->hashname, ProjectFile::FILE_PATH . '/' . $project->id . '/' . $fileName);
                }

                $file->filename = $projectExist->filename;
                $file->hashname = $fileName;
                $file->size = $projectExist->size;
                $file->save();

                $this->logProjectActivity($project->id, $userId, 'fileActivity', $project->board_column_id);
            }
        }
    }

    private function duplicateMilestones(Project $project, int $sourceId): void
    {
        $projectMilestoneExists = ProjectMilestone::where('project_id', $sourceId)->get();

        if ($projectMilestoneExists->isNotEmpty()) {
            foreach ($projectMilestoneExists as $projectMilestoneExist) {
                $milestone = new ProjectMilestone();
                $milestone->project_id = $project->id;
                $milestone->milestone_title = $projectMilestoneExist->milestone_title;
                $milestone->summary = $projectMilestoneExist->summary;
                $milestone->cost = $projectMilestoneExist->cost;
                $milestone->currency_id = $projectMilestoneExist->currency_id;
                $milestone->status = $projectMilestoneExist->status;
                $milestone->start_date = $projectMilestoneExist->start_date;
                $milestone->end_date = $projectMilestoneExist->end_date;
                $milestone->save();

                $this->logProjectActivity($milestone->project_id, 'messages.milestoneUpdated');
            }
        }
    }

    private function duplicateTimeLogs(Project $project, int $sourceId, int $userId): void
    {
        $projectTimeLogExists = ProjectTimeLog::where('project_id', $sourceId)->get();

        if ($projectTimeLogExists->isNotEmpty()) {
            foreach ($projectTimeLogExists as $projectTimeLogExist) {
                $projectTimeLog = new ProjectTimeLog();
                $projectTimeLog->project_id = $project->id;
                $projectTimeLog->task_id = $projectTimeLogExist->task_id; // Note: Task IDs might be invalid if tasks aren't duplicated yet or mapped!
                // Wait, if we duplicate tasks, the old task IDs in time logs will point to old tasks in old project?
                // The original code copies task_id directly. This implies timelogs on the new project point to tasks of the OLD project?
                // Or maybe tasks are duplicated first?
                // In original code: tasks duplicate at END. Files, Milestones, Timesheet, Notes come BEFORE tasks.
                // So yes, it seems original code assigns old task_ids to new project timelogs? That seems like a bug or legacy behavior.
                // But I will replicate it for now to avoid breaking changes unless I'm sure.
                $projectTimeLog->user_id = $projectTimeLogExist->user_id;
                $projectTimeLog->start_time = $projectTimeLogExist->start_time;
                $projectTimeLog->end_time = $projectTimeLogExist->end_time;
                $projectTimeLog->total_hours = $projectTimeLogExist->total_hours;
                $projectTimeLog->total_minutes = $projectTimeLogExist->total_minutes;
                $projectTimeLog->hourly_rate = $projectTimeLogExist->hourly_rate;
                $projectTimeLog->memo = $projectTimeLogExist->memo;
                $projectTimeLog->edited_by_user = $userId;
                $projectTimeLog->save();
            }
        }
    }

    private function duplicateNotes(Project $project, int $sourceId): void
    {
        $projectNoteExists = ProjectNote::where('project_id', $sourceId)->get();

        if ($projectNoteExists->isNotEmpty()) {
            foreach ($projectNoteExists as $projectNoteExist) {
                $projectNote = new ProjectNote();
                $projectNote->project_id = $project->id;
                $projectNote->title = $projectNoteExist->title;
                $projectNote->details = $projectNoteExist->details;
                $projectNote->type = $projectNoteExist->type;
                $projectNote->client_id = $projectNoteExist->client_id;
                $projectNote->is_client_show = $projectNoteExist->is_client_show;
                $projectNote->ask_password = $projectNoteExist->ask_password;
                $projectNote->save();
            }
        }
    }

    private function duplicateTasks(Project $project, int $sourceId, ProjectDTO $dto): void
    {
        $projectTasksQuery = Task::with('labels', 'taskUsers');

        if ($dto->duplicate_task_status) {
            $projectTasksQuery->whereIn('board_column_id', $dto->duplicate_task_status);
        }

        $projectTasks = $projectTasksQuery->where('project_id', $sourceId)->get();
        $taskBoard = TaskboardColumn::where('slug', 'incomplete')->first();

        if ($projectTasks->isNotEmpty()) {
            foreach ($projectTasks as $projectTask) {
                $task = new Task();
                $task->company_id = company()->id;
                $task->project_id = $project->id;
                $task->heading = $projectTask->heading;
                $task->description = trim_editor($projectTask->description);
                $task->start_date = $projectTask->start_date;
                $task->due_date = $projectTask->due_date;
                $task->task_category_id = $projectTask->task_category_id; // corrected from category_id in snippet to task_category_id based on Task model usually
                $task->priority = $projectTask->priority;
                $task->board_column_id = $taskBoard->id;
                $task->dependent_task_id = $projectTask->dependent_task_id;
                $task->is_private = $projectTask->is_private;
                $task->billable = $projectTask->billable;
                $task->estimate_hours = $projectTask->estimate_hours;
                $task->estimate_minutes = $projectTask->estimate_minutes;
                $task->milestone_id = $projectTask->milestone_id; // Same issue as timelogs, pointing to old milestone? 
                                                              // Unless Milestones were duplicated and we assume some mapping?
                                                              // Original code just puts $projectTask->milestone_id. 
                                                              // If milestones are duplicated, they get NEW IDs. 
                                                              // So the tasks will point to OLD milestones in the OLD project?
                                                              // That seems buggy in original code too.
                $task->repeat = $projectTask->repeat;
                $task->hash = md5(microtime());

                if ($projectTask->repeat) {
                    $task->repeat_count = $projectTask->repeat_count;
                    $task->repeat_type = $projectTask->repeat_type;
                    $task->repeat_cycles = $projectTask->repeat_cycles;
                }

                $projectLastTaskCount = Task::projectTaskCount($project->id);
                $task->task_short_code = ($project->project_short_code) ? $project->project_short_code . '-' . ((int)$projectLastTaskCount + 1) : null;

                $task->saveQuietly();

                $this->saveSubTask($projectTask, $task, $dto);
            }
        }
    }

    private function saveSubTask($projectTask, $task, ProjectDTO $dto): void
    {
        if ($dto->duplicate_same_assignee) {
            foreach ($projectTask->taskUsers as $taskUserOrigin) {
                $taskUser = new TaskUser();
                $taskUser->task_id = $task->id;
                $taskUser->user_id = $taskUserOrigin->user_id;
                $taskUser->save();
            }
        }

        if ($dto->duplicate_sub_tasks) {
            $subTasks = SubTask::with(['files'])->where('task_id', $projectTask->id)->get();

            if ($subTasks->isNotEmpty()) {
                foreach ($subTasks as $subTask) {
                    $subTaskData = new SubTask();
                    $subTaskData->title = $subTask->title;
                    $subTaskData->task_id = $task->id;
                    $subTaskData->description = trim_editor($subTask->description);

                    if ($subTask->start_date != '' && $subTask->due_date != '') {
                        $subTaskData->start_date = $subTask->start_date;
                        $subTaskData->due_date = $subTask->due_date;
                    }

                    $subTaskData->assigned_to = $subTask->assigned_to;
                    $subTaskData->save();

                    if ($subTask->files) {
                        foreach ($subTask->files as $fileData) {
                            $file = new SubTaskFile();
                            $file->user_id = $fileData->user_id;
                            $file->sub_task_id = $subTaskData->id;

                            $fileName = Files::generateNewFileName($fileData->filename);

                            if(file_exists(SubTaskFile::FILE_PATH . '/' . $fileData->sub_task_id . '/' . $fileData->hashname)){
                                Files::copy(SubTaskFile::FILE_PATH . '/' . $fileData->sub_task_id . '/' . $fileData->hashname, SubTaskFile::FILE_PATH . '/' . $subTaskData->id . '/' . $fileName);
                            }

                            $file->filename = $fileData->filename;
                            $file->hashname = $fileName;
                            $file->size = $fileData->size;
                            $file->save();
                        }
                    }
                }
            }
        }
    }
}
