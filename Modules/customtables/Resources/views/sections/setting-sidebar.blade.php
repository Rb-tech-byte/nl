@if (user()->permission('manage_module_setting') == 'all' && in_array('customtables', user_modules()))
    <x-setting-menu-item :active="$activeMenu" menu="customtables_settings" :href="route('customtables.settings')" :text="__('modules.module.customtables')"/>
@endif
