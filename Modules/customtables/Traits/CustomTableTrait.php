<?php

namespace Modules\Customtables\Traits;

use Illuminate\Support\Facades\Schema;

trait CustomTableTrait
{
    /**
     * Get columns with custom order and visibility
     * 
     * @return array
     */
    public function getColumns()
    {
        $allColumns = $this->getAllColumns();
        
        // Define the specific table name constant in the DataTable class, or derive it
        // We use the 'table' property of the DataTable if available, or class name conventions
        // Usually, the easiest is to pass a unique identifier string to this trait or define it in the class.
        // For now, let's assume we pass the table name or assume a standard property.
        // Let's rely on a property 'customTableName' if it exists, otherwise fall back to table name in DB
        // But DataTables usually have a query() method on a model.
        
        $tableName = property_exists($this, 'customTableName') ? $this->customTableName : (property_exists($this, 'table') ? $this->table : $this->tableName());

        if (class_exists(\Modules\Customtables\Models\CustomTableSetting::class) && user()) {
            $setting = \Modules\Customtables\Models\CustomTableSetting::where('user_id', user()->id)
                ->where('table_name', $tableName)
                ->first();

            if ($setting && !empty($setting->columns)) {
                $savedColumns = json_decode($setting->columns, true);
                $finalColumns = [];
                
                // 1. First, create a map of available columns for easy lookup
                $availableColumnsMap = [];
                foreach ($allColumns as $key => $col) {
                     // Check existing logic for data key
                     $dataKey = $col['data'] ?? $key;
                     $availableColumnsMap[$dataKey] = $col;
                }

                // 2. Add system columns (check, action, #) to the beginning if they exist
                // We usually want check and # at the start, Action at the end or specific place
                // To support "reordering" properly, we should put them where they belong or keep them fixed.
                // The prompt says "Adjust the order...". Usually Check and Actions are fixed.
                
                $systemColumns = ['check', 'DT_RowIndex', 'action'];
                $tempColumns = [];

                // Add Check and RowIndex first if they exist
                foreach ($systemColumns as $sysCol) {
                    if ($sysCol === 'action') continue; 
                    if (isset($availableColumnsMap[$sysCol])) {
                         $tempColumns[$sysCol] = $availableColumnsMap[$sysCol];
                    }
                }

                // 3. Loop through SAVED columns to add them in the saved order
                foreach ($savedColumns as $savedColKey) {
                    // Check if this saved column exists in the current available columns (it might have been removed from code)
                    // The saved key is the 'data' attribute
                    if (isset($availableColumnsMap[$savedColKey])) {
                        // It is visible because it is in the saved list (Selected Columns)
                        $col = $availableColumnsMap[$savedColKey];
                        $col['visible'] = true;
                        $tempColumns[$savedColKey] = $col;
                    }
                }

                // 4. (Optional) Check if there are new columns in code that are not yet in settings?
                // Typically "Selected" list means ONLY these. Hidden columns are just NOT in the list.
                // However, DataTables expects ALL columns to be defined if we want to toggle them?
                // Actually, if we return only specific columns, DataTables only renders those.
                // But generally we want to return ALL columns but with visible=false for those not selected?
                // The implementation in common DataTables is usually: define all, set visible=false.
                // But for ORDERING, the order in the array matters.
                
                // Let's append the remaining columns (not in saved list) as hidden
                foreach ($availableColumnsMap as $key => $col) {
                     if (in_array($key, $systemColumns)) continue;
                     
                     if (!array_key_exists($key, $tempColumns)) {
                         $col['visible'] = false;
                         // Add to end
                         $tempColumns[$key] = $col;
                     }
                }

                // 5. Add 'action' column at the end if it exists
                if (isset($availableColumnsMap['action'])) {
                    $tempColumns['action'] = $availableColumnsMap['action'];
                }

                return array_values($tempColumns);
            }
        }
        
        return $allColumns;
    }
    
    // Helper to get table name from various sources if simpler
     private function tableName() {
        // Implementation detail, usually simpler to set a property in the using class
        return 'generic';
    }
}
