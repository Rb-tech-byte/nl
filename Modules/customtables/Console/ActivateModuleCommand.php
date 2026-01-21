<?php

namespace Modules\Customtables\Console;

use App\Models\ModuleSetting;
use Illuminate\Console\Command;
use Nwidart\Modules\Facades\Module;

class ActivateModuleCommand extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $name = 'customtables:activate';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Add all the module settings of customtables module';

    /**
     * Execute the console command.
     *
     * @return mixed
     */
    public function handle()
    {
        $module = Module::find('Customtables') ?: Module::find('customtables');

        if ($module) {
            $this->info('Module found. creating settings...');
            $companies = \App\Models\Company::all();
            $types = ['admin', 'employee', 'client'];
            
            foreach ($companies as $company) {
                $this->info("Processing Company ID: " . $company->id);
                foreach ($types as $type) {
                    $setting = ModuleSetting::withoutGlobalScopes()->firstOrCreate([
                        'module_name' => 'customtables',
                        'type' => $type,
                        'company_id' => $company->id
                    ], [
                        'status' => 'active'
                    ]);
                    $this->info("  Setting for $type: " . ($setting->wasRecentlyCreated ? 'Created' : 'Already Exists'));
                }
            }
        } else {
            $this->error('Module Customtables not found!');
        }
    }
}
