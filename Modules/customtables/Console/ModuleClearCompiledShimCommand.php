<?php

namespace Modules\Customtables\Console;

use Illuminate\Console\Command;

class ModuleClearCompiledShimCommand extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $name = 'module:clear-compiled';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Shim for missing module:clear-compiled command to prevent 500 errors';

    /**
     * Execute the console command.
     *
     * @return mixed
     */
    public function handle()
    {
        // Do nothing or clear compiled if possible
        // This is just to prevent the "Command not found" exception
        $this->info('Shim: module:clear-compiled executed successfully.');
        return 0;
    }
}
