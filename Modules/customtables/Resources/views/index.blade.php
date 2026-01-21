@extends('layouts.app')

@push('styles')
<style>
    .column-list {
        min-height: 200px;
        border: 1px solid #e8eef3;
        padding: 10px;
        background: #f9f9f9;
        border-radius: 4px;
    }
    .column-item {
        padding: 10px;
        background: #fff;
        border: 1px solid #e8eef3;
        margin-bottom: 5px;
        cursor: grab;
        display: flex;
        align-items: center;
        border-radius: 3px;
    }
    .column-item:hover {
        background: #f1f1f1;
    }
    .column-item.dragging {
        opacity: 0.5;
    }
    .column-handle {
        margin-right: 10px;
        color: #999;
        cursor: grab;
    }
    .ghost {
        background: #eef;
        border-style: dashed;
    }
    .table-list-item {
        display: block;
        padding: 10px 15px;
        border-bottom: 1px solid #eee;
        color: #333;
        text-decoration: none;
        transition: background 0.2s;
    }
    .table-list-item:hover, .table-list-item.active {
        background: #f0f4f7;
        color: #000;
        font-weight: 500;
    }
</style>
@endpush

@section('content')

    <div class="w-100 d-flex">
        <x-setting-sidebar :activeMenu="$activeSettingMenu"/>

        <x-setting-card>
            <x-slot name="header">
                <div class="s-b-n-header" id="tabs">
                    <h2 class="mb-0 p-20 f-21 font-weight-normal text-capitalize border-bottom-grey">
                        @lang($pageTitle)
                    </h2>
                </div>
            </x-slot>

            <div class="row">
                <!-- Sidebar for Table Selection -->
                <div class="col-md-3 border-right-grey pr-0">
                    <div class="d-flex flex-column h-100 bg-white py-3">
                        <h5 class="px-3 mb-3 f-14 font-weight-bold">@lang('modules.module.customtables')</h5>
                        @php
                            $availableTables = [
                                'projects' => 'Projects',
                                'leads' => 'Leads',
                                'invoices' => 'Invoices',
                                'estimates' => 'Estimates',
                                'tasks' => 'Tasks',
                                'contracts' => 'Contracts',
                                'expenses' => 'Expenses',
                                'payments' => 'Payments',
                                'tickets' => 'Tickets',
                                'clients' => 'Clients',
                            ];
                        @endphp
                        @foreach($availableTables as $key => $name)
                            <a href="{{ route('customtables.settings', ['tab' => $key]) }}" 
                               class="table-list-item {{ $viewTable == $key ? 'active' : '' }}">
                                <i class="fa fa-table mr-2"></i> {{ $name }}
                            </a>
                        @endforeach
                    </div>
                </div>

                <!-- Main Content for Columns -->
                <div class="col-md-9 p-4">
                    <h4 class="f-16 text-capitalize f-w-500 text-dark-grey mb-4">
                        Manage Columns for: <strong>{{ ucfirst($viewTable) }}</strong>
                    </h4>
                    
                    <form id="editSettings" action="{{ route('customtables.settings.store') }}" method="POST">
                        @csrf
                        <input type="hidden" name="table_name" value="{{ $viewTable }}">
                        
                        <div class="row">
                            <!-- Available Columns (Hidden) -->
                            <div class="col-md-6">
                                <h5 class="f-14 font-weight-bold mb-2 text-primary">Available Columns (Hidden)</h5>
                                <div id="available-columns" class="column-list" data-type="available">
                                    @foreach($availableColumns as $key => $label)
                                        <div class="column-item" data-id="{{ $key }}">
                                            <i class="fa fa-bars column-handle"></i>
                                            <span>{{ $label }}</span>
                                        </div>
                                    @endforeach
                                </div>
                                <small class="text-muted mt-2 d-block">Drag items here to hide them from the table.</small>
                            </div>

                            <!-- Selected Columns (Visible) -->
                            <div class="col-md-6">
                                <h5 class="f-14 font-weight-bold mb-2 text-success">Selected Columns (Visible)</h5>
                                <div id="selected-columns" class="column-list" data-type="selected">
                                    @foreach($selectedColumns as $key => $label)
                                        <div class="column-item" data-id="{{ $key }}">
                                            <i class="fa fa-bars column-handle"></i>
                                            <span>{{ $label }}</span>
                                            <input type="hidden" name="columns[]" value="{{ $key }}">
                                        </div>
                                    @endforeach
                                    
                                    @if(empty($selectedColumns))
                                        <div class="text-center text-muted p-3 empty-msg">Drag columns here</div>
                                    @endif
                                </div>
                                <small class="text-muted mt-2 d-block">Drag to reorder. Items here will be shown in the table.</small>
                            </div>
                        </div>

                        <div class="w-100 border-top-grey d-flex justify-content-end px-0 py-3 mt-4">
                            <x-forms.button-primary id="save-form" class="mr-3" icon="check">@lang('app.save')</x-forms.button-primary>
                        </div>
                    </form>
                </div>
            </div>

        </x-setting-card>
    </div>

@endsection

@push('scripts')
<script src="https://cdnjs.cloudflare.com/ajax/libs/Sortable/1.14.0/Sortable.min.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        const availableList = document.getElementById('available-columns');
        const selectedList = document.getElementById('selected-columns');

        // Initialize Sortable for Available list
        new Sortable(availableList, {
            group: 'columns', // set both lists to same group
            animation: 150,
            ghostClass: 'ghost',
            onEnd: function (evt) {
                updateInputs();
            }
        });

        // Initialize Sortable for Selected list
        new Sortable(selectedList, {
            group: 'columns',
            animation: 150,
            ghostClass: 'ghost',
            onEnd: function (evt) {
                updateInputs();
            }
        });

        function updateInputs() {
            // Remove existing hidden inputs from both lists just to be safe (though mainly selected needs them)
            $('#available-columns input[name="columns[]"]').remove();
            
            // Ensure selected list items have the hidden input
            $('#selected-columns .column-item').each(function() {
                const id = $(this).data('id');
                if ($(this).find('input').length === 0) {
                   $(this).append('<input type="hidden" name="columns[]" value="' + id + '">');
                }
            });
            
             // Ensure available list items DO NOT have the hidden input
            $('#available-columns .column-item input[name="columns[]"]').remove();
        }

        $('#save-form').click(function () {
            const url = "{{ route('customtables.settings.store') }}";
            $.easyAjax({
                url: url,
                container: '#editSettings',
                type: "POST",
                data: $('#editSettings').serialize()
            })
        });
    });
</script>
@endpush
