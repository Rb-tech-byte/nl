<?php

namespace Modules\Customtables\Http\Controllers;

use App\Http\Controllers\AccountBaseController;
use Illuminate\Http\Request;
use Modules\Customtables\Models\CustomTableSetting;
use App\DataTables\ProjectsDataTable;

class CustomTablesController extends AccountBaseController
{
    public function __construct()
    {
        parent::__construct();
        $this->pageTitle = 'Custom Table Columns';
        $this->activeSettingMenu = 'customtables_settings';
    }

    public function index()
    {
        $viewTable = request('tab') ?: 'projects';
        
        $tables = [
            'projects' => \App\DataTables\ProjectsDataTable::class,
            'leads' => \App\DataTables\DealsDataTable::class,
            'invoices' => \App\DataTables\InvoicesDataTable::class,
            'estimates' => \App\DataTables\EstimatesDataTable::class,
            'tasks' => \App\DataTables\TasksDataTable::class,
            'contracts' => \App\DataTables\ContractsDataTable::class,
            'expenses' => \App\DataTables\ExpensesDataTable::class,
            'payments' => \App\DataTables\PaymentsDataTable::class,
            'tickets' => \App\DataTables\TicketDataTable::class,
            'clients' => \App\DataTables\ClientsDataTable::class,
        ];

        // Ensure table exists
        if(!array_key_exists($viewTable, $tables)){
            $viewTable = 'projects';
        }

        $dataTableClass = $tables[$viewTable];
        
        // For Tickets, it was TicketController in route list, but usually there is a DataTable.
        // Let's stick to confirmed ones. If class doesn't exist, fallback or error.
        if(!class_exists($dataTableClass)){
             // Fallback for demo if generic naming fails
             $dataTableClass = \App\DataTables\ProjectsDataTable::class; 
        }

        // Instantiate
        $dataTable = new $dataTableClass();
        
        $columns = $dataTable->getAllColumns();
        
        // Prepare Available Columns Map (Title -> Key)
        $allColumns = [];
        foreach ($columns as $label => $col) {
            // Skip check, #, and action columns for the UI Management
            if ($label === 'check' || $label === '#' || (isset($col['data']) && ($col['data'] === 'action' || $col['data'] === 'DT_RowIndex'))) {
                continue;
            }
            $title = is_string($label) ? $label : ($col['title'] ?? $col['data']);
            // Strip HTML like checkboxes or sort icons if present in title
            $title = strip_tags($title);
            
            $allColumns[$col['data']] = $title;
        }
        
        $setting = CustomTableSetting::where('user_id', user()->id)
            ->where('table_name', $viewTable)
            ->first();
            
        $tempSavedColumns = [];
        if ($setting) {
            $tempSavedColumns = json_decode($setting->columns, true);
        } else {
             // Defaults
             foreach ($columns as $col) {
                 if (!isset($col['visible']) || $col['visible'] === true) {
                     if (isset($col['data']) && $col['data'] !== 'action' && $col['data'] !== 'DT_RowIndex') {
                         $tempSavedColumns[] = $col['data'];
                     }
                 }
             }
        }

        // Selected Columns (In Order) with Titles
        $selectedColumns = [];
        foreach($tempSavedColumns as $key) {
             if(isset($allColumns[$key])) {
                 $selectedColumns[$key] = $allColumns[$key];
                 // Remove from available so it doesn't show up twice
                 unset($allColumns[$key]);
             }
        }
        
        // Remaining in $allColumns are the "Available" ones that are currently hidden
        $availableColumns = $allColumns;
        
        $this->viewTable = $viewTable;
        $this->tables = array_keys($tables);

        return view('customtables::index', $this->data + compact('availableColumns', 'selectedColumns', 'viewTable'));
    }
    
    public function store(Request $request)
    {
        $columns = $request->columns ?? [];
        $table = $request->table_name ?? 'projects';
        
        CustomTableSetting::updateOrCreate(
            ['user_id' => user()->id, 'table_name' => $table],
            ['columns' => json_encode($columns)]
        );
        
        return \App\Helper\Reply::success(__('messages.updateSuccess'));
    }
}
