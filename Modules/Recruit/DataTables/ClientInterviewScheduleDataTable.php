<?php

namespace Modules\Recruit\DataTables;

use App\DataTables\BaseDataTable;
use Modules\Recruit\Entities\RecruitInterviewSchedule;
use Modules\Recruit\Entities\RecruitJobApplication;
use Yajra\DataTables\Html\Column;
use Carbon\Carbon;

class ClientInterviewScheduleDataTable extends BaseDataTable
{
    public function dataTable($query)
    {
        return datatables()
            ->eloquent($query)
            ->addIndexColumn()
            ->addColumn('job_title', function ($row) {
                return $row->jobApplication && $row->jobApplication->job ? $row->jobApplication->job->title : '--';
            })
            ->addColumn('stage_name', function ($row) {
                return $row->stage ? $row->stage->name : '--';
            })
            ->addColumn('interview_date', function ($row) {
                return Carbon::parse($row->interview_date_time)->format(company()->date_format . ' ' . company()->time_format);
            })
            ->addColumn('status_badge', function ($row) {
                $now = now();
                $interviewTime = Carbon::parse($row->interview_date_time);
                
                if ($interviewTime->isFuture()) {
                    return '<span class="badge badge-primary"><i class="fa fa-clock mr-1"></i> Upcoming</span>';
                } else {
                    return '<span class="badge badge-secondary"><i class="fa fa-check mr-1"></i> Completed</span>';
                }
            })
            ->addColumn('action', function ($row) {
                $action = '<div class="task_view">
                    <a href="' . route('client.jobs.interview.show', $row->id) . '" class="btn btn-sm btn-primary">
                        <i class="fa fa-eye"></i> ' . __('app.view') . '
                    </a>
                </div>';
                return $action;
            })
            ->rawColumns(['status_badge', 'action']);
    }

    public function query(RecruitInterviewSchedule $model)
    {
        $applicationIds = RecruitJobApplication::where('email', user()->email)
            ->where('company_id', company()->id)
            ->pluck('id');

        return $model->with(['jobApplication.job', 'stage'])
            ->whereIn('recruit_job_application_id', $applicationIds)
            ->select('recruit_interview_schedules.*');
    }

    public function html()
    {
        return $this->setBuilder('client-interviews-table')
            ->parameters([
                'initComplete' => 'function () {
                    window.LaravelDataTables["client-interviews-table"].buttons().container()
                    .appendTo("#file-actions")
                }',
                'fnDrawCallback' => 'function( oSettings ) {
                    $("body").tooltip({
                        selector: \'[data-toggle="tooltip"]\'
                    })
                }',
            ]);
    }

    protected function getColumns()
    {
        return [
            '#' => ['data' => 'DT_RowIndex', 'orderable' => false, 'searchable' => false, 'visible' => false],
            __('recruit::modules.job.jobTitle') => ['data' => 'job_title', 'name' => 'jobApplication.job.title', 'title' => __('recruit::modules.job.jobTitle')],
            __('recruit::modules.interviewSchedule.stage') => ['data' => 'stage_name', 'name' => 'stage.name', 'title' => __('recruit::modules.interviewSchedule.stage')],
            __('recruit::modules.interviewSchedule.interviewDateTime') => ['data' => 'interview_date', 'name' => 'interview_date_time', 'title' => __('recruit::modules.interviewSchedule.interviewDateTime')],
            __('app.status') => ['data' => 'status_badge', 'name' => 'interview_date_time', 'title' => __('app.status')],
            Column::computed('action', __('app.action'))
                ->exportable(false)
                ->printable(false)
                ->orderable(false)
                ->searchable(false)
                ->addClass('text-right pr-20')
        ];
    }
}
