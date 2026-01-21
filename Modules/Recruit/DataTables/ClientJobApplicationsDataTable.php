<?php

namespace Modules\Recruit\DataTables;

use App\DataTables\BaseDataTable;
use Modules\Recruit\Entities\RecruitJobApplication;
use Yajra\DataTables\Html\Column;

class ClientJobApplicationsDataTable extends BaseDataTable
{
    public function dataTable($query)
    {
        return datatables()
            ->eloquent($query)
            ->addIndexColumn()
            ->addColumn('check', function ($row) {
                return '<input type="checkbox" class="select-table-row" id="datatable-row-' . $row->id . '" name="datatable_ids[]" value="' . $row->id . '" onclick="dataTableRowCheck(' . $row->id . ')">';
            })
            ->addColumn('job_title', function ($row) {
                return $row->job ? $row->job->title : '--';
            })
            ->addColumn('application_status', function ($row) {
                $status = $row->applicationStatus;
                return '<span class="badge badge-pill" style="background-color: ' . $status->color . '">' . $status->status . '</span>';
            })
            ->addColumn('applied_date', function ($row) {
                return $row->created_at->format(company()->date_format);
            })
            ->addColumn('location', function ($row) {
                return $row->location ? $row->location->location : '--';
            })
            ->addColumn('action', function ($row) {
                $action = '<div class="task_view">
                    <a href="' . route('client.jobs.application.show', $row->id) . '" class="btn btn-sm btn-primary">
                        <i class="fa fa-eye"></i> ' . __('app.view') . '
                    </a>
                </div>';
                return $action;
            })
            ->rawColumns(['check', 'application_status', 'action'])
            ->removeColumn('recruit_application_status_id');
    }

    public function query(RecruitJobApplication $model)
    {
        return $model->with(['job', 'applicationStatus', 'location'])
            ->where('email', user()->email)
            ->where('company_id', company()->id)
            ->select('recruit_job_applications.*');
    }

    public function html()
    {
        return $this->setBuilder('client-applications-table')
            ->parameters([
                'initComplete' => 'function () {
                    window.LaravelDataTables["client-applications-table"].buttons().container()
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
            __('recruit::modules.job.jobTitle') => ['data' => 'job_title', 'name' => 'job.title', 'title' => __('recruit::modules.job.jobTitle')],
            __('recruit::modules.jobApplication.appliedDate') => ['data' => 'applied_date', 'name' => 'created_at', 'title' => __('recruit::modules.jobApplication.appliedDate')],
            __('recruit::modules.jobApplication.location') => ['data' => 'location', 'name' => 'location.location', 'title' => __('recruit::modules.jobApplication.location')],
            __('recruit::modules.jobApplication.status') => ['data' => 'application_status', 'name' => 'applicationStatus.status', 'title' => __('recruit::modules.jobApplication.status')],
            Column::computed('action', __('app.action'))
                ->exportable(false)
                ->printable(false)
                ->orderable(false)
                ->searchable(false)
                ->addClass('text-right pr-20')
        ];
    }
}
