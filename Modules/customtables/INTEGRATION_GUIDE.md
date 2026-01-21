# Custom Tables Integration Guide

## Quick Reference: Adding CustomTableTrait to a DataTable

When integrating a new DataTable with the Custom Tables module, follow these steps:

### Step 1: Add the Trait and Property
```php
class YourDataTable extends BaseDataTable
{
    use \Modules\Customtables\Traits\CustomTableTrait;
    protected $customTableName = 'your_table_name'; // e.g., 'invoices', 'tasks', etc.
    
    // ... rest of your class
}
```

### Step 2: Remove getColumns() Method
Delete the existing `getColumns()` method from your DataTable class. The trait will provide this method.

### Step 3: Add getAllColumns() Method
Add a new `getAllColumns()` method that returns all available columns:

```php
/**
 * Get all available columns.
 *
 * @return array
 */
public function getAllColumns()
{
    $data = [
        'check' => [
            'title' => '<input type="checkbox" name="select_all_table" id="select-all-table" onclick="selectAllTable(this)">',
            'exportable' => false,
            'orderable' => false,
            'searchable' => false
        ],
        '#' => ['data' => 'DT_RowIndex', 'orderable' => false, 'searchable' => false, 'visible' => false, 'title' => '#'],
        // Add your columns here...
        __('Column Label') => ['data' => 'column_key', 'name' => 'table.column', 'title' => __('Column Label')],
    ];

    $action = [
        Column::computed('action', __('app.action'))
            ->exportable(false)
            ->printable(false)
            ->orderable(false)
            ->searchable(false)
            ->addClass('text-right pr-20')
    ];

    return array_merge($data, CustomFieldGroup::customFieldsDataMerge(new YourModel()), $action);
}
```

### Step 4: Register in Controller
Add your DataTable to the `$tables` array in `CustomTablesController`:

```php
$tables = [
    'your_table_name' => \App\DataTables\YourDataTable::class,
];
```

## Completed Integrations

✅ **ProjectsDataTable** → `projects`
✅ **DealsDataTable** → `leads`  
✅ **InvoicesDataTable** → `invoices`
✅ **ContractsDataTable** → `contracts`
✅ **TasksDataTable** → `tasks`
✅ **EstimatesDataTable** → `estimates`
✅ **ClientsDataTable** → `clients`
✅ **ExpensesDataTable** → `expenses`
✅ **PaymentsDataTable** → `payments`
✅ **TicketDataTable** → `tickets`

## All DataTables Integrated! 🎉

All 10 major DataTables have been successfully integrated with the Custom Tables module!

## Important Notes

1. **System Columns**: The trait automatically preserves system columns (`check`, `action`, `DT_RowIndex`) - they cannot be hidden.

2. **Column Data Key**: The `data` key in each column definition is used as the unique identifier for saving user preferences.

3. **Visibility**: Columns with `'visible' => false` are hidden by default but can be shown by users.

4. **Custom Fields**: Always merge custom fields at the end using `CustomFieldGroup::customFieldsDataMerge()`.

5. **Action Column**: Always add the action column last in the array.

## Troubleshooting

### Error: "Call to undefined method getAllColumns()"
**Solution**: Add the `getAllColumns()` method to your DataTable class (see Step 3 above).

### Columns not showing in settings
**Solution**: Ensure each column has a unique `data` key and that system columns are properly defined.

### Settings not persisting
**Solution**: Check that `customTableName` matches the table name in the controller's `$tables` array.
