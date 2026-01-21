<?php

namespace App\DataTables;

use App\DataTables\BaseDataTable;
use Modules\CustomForms\Models\CustomForm;
use Modules\CustomForms\Models\CustomFormSubmission;
use Yajra\DataTables\Html\Button;
use Yajra\DataTables\Html\Column;
use Illuminate\Support\Str;

class SubmissionsDataTable extends BaseDataTable
{
    private $formId;
    private $form;

    public function __construct($formId = null)
    {
        parent::__construct();
        if ($formId) {
            $this->formId = $formId;
            $this->form = CustomForm::with('fields')->find($formId);
        }
    }

    public function setFormId($id) {
        $this->formId = $id;
        $this->form = CustomForm::with('fields')->findOrFail($id);
        return $this;
    }

    public function getForm() {
        return $this->form;
    }

    public function dataTable($query)
    {
        $datatables = datatables()->eloquent($query);
        $datatables->addIndexColumn();
        
        // Add columns for form fields
        foreach ($this->form->fields as $field) {
            $datatables->addColumn($field->name, function ($row) use ($field) {
                $data = $row->data;
                $value = $data[$field->name] ?? '-';
                
                if (is_array($value)) {
                    return implode(', ', $value);
                }
                
                if ($field->type == 'file' && $value != '-' && $value != '') {
                    // Check if value looks like a file path
                    return '<a href="' . asset('storage/' . $value) . '" target="_blank" class="text-dark-grey underline"><i class="fa fa-paperclip mr-1"></i> Download File</a>';
                }

                return Str::limit($value, 50);
            })->rawColumns([$field->name]);
        }
        
        $datatables->addColumn('action', function ($row) {
             $action = '<div class="task_view">
                <div class="dropdown">
                    <a class="task_view_more d-flex align-items-center justify-content-center dropdown-toggle" type="link"
                        id="dropdownMenuLink-' . $row->id . '" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                        <i class="icon-options-vertical icons"></i>
                    </a>
                    <div class="dropdown-menu dropdown-menu-right" aria-labelledby="dropdownMenuLink-' . $row->id . '">
                        <a href="javascript:;" class="dropdown-item view-submission" data-submission-id="' . $row->id . '" data-submission-data=\'' . json_encode($row->data, JSON_HEX_APOS | JSON_HEX_QUOT) . '\'>
                            <i class="fa fa-eye mr-2"></i> ' . __('app.view') . '
                        </a>
                        <a href="javascript:;" class="dropdown-item delete-table-row" data-submission-id="' . $row->id . '">
                            <i class="fa fa-trash mr-2"></i> ' . __('app.delete') . '
                        </a>
                    </div>
                </div>
            </div>';
            return $action;
        });

        $datatables->editColumn('created_at', function ($row) {
            return $row->created_at->timezone($this->company->timezone)->format($this->company->date_format . ' ' . $this->company->time_format);
        });

        $rawColumns = ['action'];
        foreach($this->form->fields as $field) {
            $rawColumns[] = $field->name;
        }

        return $datatables->rawColumns($rawColumns);
    }

    public function query(CustomFormSubmission $model)
    {
        return $model->where('custom_form_id', $this->formId)->latest();
    }

    public function html()
    {
        $builder = $this->setBuilder('submissions-table')
            ->parameters([
                'initComplete' => 'function () {
                   window.LaravelDataTables["submissions-table"].buttons().container()
                    .appendTo("#table-actions")
                }',
                'fnDrawCallback' => 'function( oSettings ) {
                    $("body").tooltip({
                        selector: \'[data-toggle="tooltip"]\'
                    })
                }',
            ]);
            
        return $builder->buttons(Button::make(['extend' => 'excel', 'text' => '<i class="fa fa-file-export"></i> ' . trans('app.exportExcel')]))
                       ->buttons(Button::make(['extend' => 'print', 'text' => '<i class="fa fa-print"></i> ' . trans('app.print')]));
    }

    public function getColumns()
    {
        $columns = [
            '#' => ['data' => 'DT_RowIndex', 'orderable' => false, 'searchable' => false],
            __('app.date') => ['data' => 'created_at', 'name' => 'created_at', 'title' => 'Submitted At']
        ];

        if ($this->form) {
            foreach ($this->form->fields as $field) {
                $columns[$field->label] = ['data' => $field->name, 'name' => $field->name, 'title' => $field->label, 'orderable' => false, 'searchable' => false];
            }
        }

        $columns[__('app.action')] = [
            'data' => 'action',
            'name' => 'action',
            'exportable' => false,
            'printable' => false,
            'orderable' => false,
            'searchable' => false,
            'class' => 'text-right pr-20'
        ];

        return $columns;
    }

    protected function filename(): string
    {
        return 'Submissions_' . date('YmdHis');
    }
}
