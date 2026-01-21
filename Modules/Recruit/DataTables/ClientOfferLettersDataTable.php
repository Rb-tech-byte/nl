<?php

namespace Modules\Recruit\DataTables;

use App\DataTables\BaseDataTable;
use Modules\Recruit\Entities\RecruitJobOfferLetter;
use Modules\Recruit\Entities\RecruitJobApplication;
use Yajra\DataTables\Html\Column;

class ClientOfferLettersDataTable extends BaseDataTable
{
    public function dataTable($query)
    {
        return datatables()
            ->eloquent($query)
            ->addIndexColumn()
            ->addColumn('job_title', function ($row) {
                return $row->job ? $row->job->title : '--';
            })
            ->addColumn('offer_date', function ($row) {
                return $row->created_at->format(company()->date_format);
            })
            ->addColumn('expected_joining', function ($row) {
                return $row->expected_joining_date ? \Carbon\Carbon::parse($row->expected_joining_date)->format(company()->date_format) : '--';
            })
            ->addColumn('status_badge', function ($row) {
                $statusColors = [
                    'pending' => 'warning',
                    'accept' => 'success',
                    'decline' => 'danger',
                    'withdraw' => 'secondary'
                ];
                
                $color = $statusColors[$row->status] ?? 'secondary';
                $statusText = ucfirst($row->status);
                
                return '<span class="badge badge-' . $color . '">' . $statusText . '</span>';
            })
            ->addColumn('action', function ($row) {
                $action = '<div class="task_view">
                    <a href="' . route('client.jobs.offer.show', $row->id) . '" class="btn btn-sm btn-primary mr-1">
                        <i class="fa fa-eye"></i> ' . __('app.view') . '
                    </a>';
                
                if ($row->status == 'pending') {
                    $action .= '<a href="' . route('front.job-offer-letter', $row->hash) . '" class="btn btn-sm btn-success" target="_blank">
                        <i class="fa fa-file-signature"></i> ' . __('recruit::modules.offerletter.respond') . '
                    </a>';
                }
                
                $action .= '</div>';
                return $action;
            })
            ->rawColumns(['status_badge', 'action']);
    }

    public function query(RecruitJobOfferLetter $model)
    {
        $applicationIds = RecruitJobApplication::where('email', user()->email)
            ->where('company_id', company()->id)
            ->pluck('id');

        return $model->with(['job', 'jobApplication'])
            ->whereIn('recruit_job_application_id', $applicationIds)
            ->select('recruit_job_offer_letters.*');
    }

    public function html()
    {
        return $this->setBuilder('client-offers-table')
            ->parameters([
                'initComplete' => 'function () {
                    window.LaravelDataTables["client-offers-table"].buttons().container()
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
            __('recruit::modules.offerletter.offerDate') => ['data' => 'offer_date', 'name' => 'created_at', 'title' => __('recruit::modules.offerletter.offerDate')],
            __('recruit::modules.offerletter.expectedJoiningDate') => ['data' => 'expected_joining', 'name' => 'expected_joining_date', 'title' => __('recruit::modules.offerletter.expectedJoiningDate')],
            __('app.status') => ['data' => 'status_badge', 'name' => 'status', 'title' => __('app.status')],
            Column::computed('action', __('app.action'))
                ->exportable(false)
                ->printable(false)
                ->orderable(false)
                ->searchable(false)
                ->addClass('text-right pr-20')
        ];
    }
}
