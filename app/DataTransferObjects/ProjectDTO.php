<?php

namespace App\DataTransferObjects;

use Illuminate\Http\Request;

class ProjectDTO extends BaseDTO
{
    public function __construct(
        public readonly string $project_name,
        public readonly ?string $project_code = null,
        public readonly ?string $start_date = null,
        public readonly ?string $deadline = null,
        public readonly ?string $project_summary = null,
        public readonly ?int $category_id = null,
        public readonly ?string $client_view_task = 'disable',
        public readonly ?string $allow_client_notification = 'disable',
        public readonly ?string $manual_timelog = 'disable',
        public readonly ?float $project_budget = null,
        public readonly ?int $currency_id = null,
        public readonly ?float $hours_allocated = null,
        public readonly ?string $status = 'not started',
        public readonly ?string $miro_board_id = null,
        public readonly bool $client_access = false,
        public readonly bool $enable_miroboard = false,
        public readonly ?string $calculate_task_progress = null,
        public readonly ?string $notes = null,
        public readonly bool $public = false,
        public readonly ?array $project_labels = null,
        public readonly ?array $team_id = null,
        public readonly ?int $template_id = null,
        public readonly ?int $duplicateProjectID = null,
        public readonly ?array $custom_fields_data = null,
        public readonly ?int $client_id = null,
        public readonly ?float $completion_percent = null,
        public readonly ?array $member_id = null,
        public readonly ?string $public_gantt_chart = null,
        public readonly ?string $public_taskboard = null,
        public readonly ?string $need_approval_by_admin = null,
        public readonly ?string $type = null, // for 'duplicateProject' check
        public readonly ?bool $without_deadline = false,
        public readonly bool $duplicate_files = false,
        public readonly bool $duplicate_milestones = false,
        public readonly bool $duplicate_time_sheets = false,
        public readonly bool $duplicate_notes = false,
        public readonly bool $duplicate_tasks = false,
        public readonly ?array $duplicate_task_status = null,
        public readonly bool $duplicate_same_assignee = false,
        public readonly bool $duplicate_sub_tasks = false,
        public readonly bool $duplicate_members = false,
    ) {}

    public static function fromRequest(Request $request): static
    {
        return new static(
            project_name: $request->project_name,
            project_code: $request->project_code,
            start_date: $request->start_date ? companyToYmd($request->start_date) : null,
            deadline: (!$request->has('without_deadline') && $request->deadline) ? companyToYmd($request->deadline) : null,
            project_summary: $request->project_summary ? trim_editor($request->project_summary) : null,
            category_id: $request->category_id ? (int)$request->category_id : null,
            client_view_task: $request->client_view_task ? 'enable' : 'disable',
            allow_client_notification: $request->client_task_notification ? 'enable' : 'disable',
            manual_timelog: $request->manual_timelog ? 'enable' : 'disable',
            project_budget: $request->project_budget ? (float)$request->project_budget : null,
            currency_id: $request->currency_id ? (int)$request->currency_id : company()->currency_id,
            hours_allocated: $request->hours_allocated ? (float)$request->hours_allocated : null,
            status: $request->status ?? 'not started',
            miro_board_id: $request->miro_board_id,
            client_access: $request->has('client_access') && $request->client_access ? true : false,
            enable_miroboard: $request->has('miroboard_checkbox') && $request->miroboard_checkbox ? true : false,
            calculate_task_progress: $request->calculate_task_progress,
            notes: $request->notes ? trim_editor($request->notes) : null,
            public: $request->has('public') && $request->public ? true : false,
            project_labels: $request->project_labels,
            team_id: $request->team_id,
            template_id: $request->template_id ? (int)$request->template_id : null,
            duplicateProjectID: $request->duplicateProjectID ? (int)$request->duplicateProjectID : null,
            custom_fields_data: $request->custom_fields_data,
            client_id: $request->client_id == 'null' || $request->client_id == '' ? null : (int)$request->client_id,
            completion_percent: $request->completion_percent ? (float)$request->completion_percent : null,
            member_id: $request->member_id,
            public_gantt_chart: $request->public_gantt_chart ?? 'enable',
            public_taskboard: $request->public_taskboard ?? 'enable',
            need_approval_by_admin: $request->need_approval_by_admin ?? '0',
            type: $request->type,
            without_deadline: $request->has('without_deadline'),
            // Duplication Flags
            duplicate_files: $request->has('file'),
            duplicate_milestones: $request->has('milestone'),
            duplicate_time_sheets: $request->has('time_sheet'),
            duplicate_notes: $request->has('note'),
            duplicate_tasks: $request->has('task'),
            duplicate_task_status: $request->task_status,
            duplicate_same_assignee: $request->has('same_assignee'),
            duplicate_sub_tasks: $request->has('sub_task'),
            duplicate_members: $request->has('member') // Assuming 'member' might be a flag, though not explicitly seen in the snippet, good to have placeholders if needed.
        );
    }
}
