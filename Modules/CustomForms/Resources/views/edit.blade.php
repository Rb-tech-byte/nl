@extends('layouts.app')

@push('styles')
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
<style>
    .builder-container {
        display: flex;
        gap: 20px;
        height: calc(100vh - 150px);
    }
    .field-toolbox {
        flex: 0 0 250px;
        background: #fff;
        border: 1px solid #e8eef3;
        border-radius: 5px;
        padding: 15px;
        overflow-y: auto;
    }
    .field-preview {
        flex: 1;
        background: #f9f9f9;
        border: 1px solid #e8eef3;
        border-radius: 5px;
        padding: 20px;
        overflow-y: auto;
        position: relative;
    }
    .field-properties {
        flex: 0 0 300px;
        background: #fff;
        border: 1px solid #e8eef3;
        border-radius: 5px;
        padding: 15px;
        overflow-y: auto;
        display: none; /* Hidden by default until field selected */
    }
    .toolbox-item {
        background: #f1f3f4;
        border: 1px solid #ddd;
        padding: 10px;
        margin-bottom: 8px;
        border-radius: 4px;
        cursor: move;
        display: flex;
        align-items: center;
        gap: 10px;
        font-size: 14px;
    }
    .toolbox-item:hover {
        background: #e1e3e4;
    }
    .form-canvas {
        min-height: 100%;
        background: #fff;
        border: 1px dashed #ccc;
        border-radius: 4px;
        padding: 20px;
    }
    .form-canvas.drag-over {
        background: #f0f8ff;
        border-color: #007bff;
    }
    .form-field-item {
        background: #fff;
        border: 1px solid #eee;
        padding: 15px;
        margin-bottom: 10px;
        border-radius: 4px;
        position: relative;
        cursor: pointer;
        transition: all 0.2s;
    }
    .form-field-item:hover {
        border-color: #007bff;
        box-shadow: 0 2px 5px rgba(0,0,0,0.05);
    }
    .form-field-item.active {
        border-color: #007bff;
        border-left: 4px solid #007bff;
    }
    .form-field-item .field-actions {
        position: absolute;
        right: 10px;
        top: 10px;
        display: none;
    }
    .form-field-item:hover .field-actions {
        display: block;
    }
    .ghost-class {
        opacity: 0.5;
        background: #e8eef3;
    }
</style>
@endpush

@section('content')
<div class="content-wrapper">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h4 class="mb-0">Form Builder: {{ $form->title }}</h4>
        <div>
            <a href="{{ route('customforms.submissions', $form->id) }}" class="btn btn-outline-secondary btn-sm mr-2">
                <i class="fa fa-list"></i> View Submissions
            </a>
            <a href="{{ route('customforms.public.show', $form->public_token) }}" target="_blank" class="btn btn-outline-secondary btn-sm mr-2">
                <i class="fa fa-eye"></i> Preview Public Form
            </a>
            <button id="save-form" class="btn btn-primary btn-sm">
                <i class="fa fa-save"></i> Save Form
            </button>
        </div>
    </div>

    <div class="builder-container">
        <!-- Sidebar: Available Fields -->
        <div class="field-toolbox">
            <h5 class="mb-3 f-16">Fields</h5>
            <div id="toolbox-items">
                <div class="toolbox-item" data-type="text" data-label="Text Input">
                    <i class="fa fa-font"></i> Text Input
                </div>
                <div class="toolbox-item" data-type="textarea" data-label="Text Area">
                    <i class="fa fa-align-left"></i> Text Area
                </div>
                <div class="toolbox-item" data-type="email" data-label="Email">
                    <i class="fa fa-envelope"></i> Email
                </div>
                <div class="toolbox-item" data-type="number" data-label="Number">
                    <i class="fa fa-hashtag"></i> Number
                </div>
                <div class="toolbox-item" data-type="select" data-label="Dropdown">
                    <i class="fa fa-caret-square-down"></i> Dropdown
                </div>
                <div class="toolbox-item" data-type="checkbox" data-label="Checkbox">
                    <i class="fa fa-check-square"></i> Checkbox
                </div>
                <div class="toolbox-item" data-type="radio" data-label="Radio Group">
                    <i class="fa fa-dot-circle"></i> Radio Group
                </div>
                <div class="toolbox-item" data-type="date" data-label="Date">
                    <i class="fa fa-calendar"></i> Date
                </div>
                <div class="toolbox-item" data-type="file" data-label="File Upload">
                    <i class="fa fa-cloud-upload-alt"></i> File Upload
                </div>
            </div>
            
            <div class="mt-4">
                <h5 class="f-16 mb-2">Instructions</h5>
                <p class="f-12 text-muted">Drag fields from here to the canvas on the right. Click on a field in the canvas to edit its properties.</p>
            </div>
        </div>

        <!-- Main: Form Preview -->
        <div class="field-preview">
            <div class="text-center mb-3 text-muted f-12">Form Canvas</div>
            <div id="form-canvas" class="form-canvas">
                <!-- Fields will be dropped here -->
                @if($form->fields->isEmpty())
                <div class="text-center text-muted p-5 empty-msg">
                    Drag fields here to start building
                </div>
                @endif
            </div>
        </div>

        <!-- Sidebar: Field Properties -->
        <div class="field-properties" id="property-panel">
            <h5 class="mb-3 f-16">Field Properties</h5>
            <form id="property-form">
                <div class="form-group">
                    <label>Label</label>
                    <input type="text" class="form-control" id="prop-label">
                </div>
                <div class="form-group">
                    <label>Placeholder</label>
                    <input type="text" class="form-control" id="prop-placeholder">
                </div>
                
                <div class="form-group" id="prop-options-group" style="display:none">
                    <label>Options (Comma separated)</label>
                    <textarea class="form-control" id="prop-options" rows="3"></textarea>
                    <small>For Dropdown, Radio, etc.</small>
                </div>

                <div class="form-group">
                    <label>Module Mapping (Optional)</label>
                    <select class="form-control" id="prop-mapping">
                        <option value="">None</option>
                        <optgroup label="Lead">
                            <option value="lead.client_name">Client Name</option>
                            <option value="lead.client_email">Client Email</option>
                            <option value="lead.note">Note</option>
                            <option value="lead.company_name">Company Name</option>
                        </optgroup>
                        <optgroup label="Ticket">
                            <option value="ticket.subject">Subject</option>
                            <option value="ticket.description">Description</option>
                            <option value="ticket.priority">Priority</option>
                        </optgroup>
                        <optgroup label="Client">
                            <option value="client.name">Name</option>
                            <option value="client.email">Email</option>
                            <option value="client.mobile">Mobile</option>
                        </optgroup>
                    </select>
                </div>
                
                <div class="form-check mb-3">
                    <input type="checkbox" class="form-check-input" id="prop-required">
                    <label class="form-check-label" for="prop-required">Required Field</label>
                </div>

                <button type="button" class="btn btn-danger btn-sm btn-block" id="delete-field">Delete Field</button>
            </form>
            <div id="no-selection-msg" class="text-muted text-center mt-5">
                Select a field to edit properties
            </div>
        </div>
    </div>
</div>
@endsection

@push('scripts')
<script src="https://cdnjs.cloudflare.com/ajax/libs/Sortable/1.15.0/Sortable.min.js"></script>
<script>
    let currentFields = <?php echo json_encode($form->fields); ?>;
    let activeFieldIndex = -1;

    document.addEventListener('DOMContentLoaded', function () {
        const toolbox = document.getElementById('toolbox-items');
        const canvas = document.getElementById('form-canvas');
        
        // Initialize existing fields
        renderFields();

        // Sortable for Toolbox (Clone)
        new Sortable(toolbox, {
            group: {
                name: 'shared',
                pull: 'clone',
                put: false
            },
            sort: false,
            animation: 150
        });

        // Sortable for Canvas
        new Sortable(canvas, {
            group: 'shared',
            animation: 150,
            ghostClass: 'ghost-class',
            onAdd: function (evt) {
                const item = evt.item;
                const type = item.getAttribute('data-type');
                const label = item.getAttribute('data-label');
                
                // Remove the dragged element (we will render properly from array)
                item.parentNode.removeChild(item);

                // Add to data
                addField(type, label, evt.newIndex);
            },
            onUpdate: function (evt) {
                // Handle reordering in array
                const movedItem = currentFields.splice(evt.oldIndex, 1)[0];
                currentFields.splice(evt.newIndex, 0, movedItem);
                
                // Re-render to ensure index consistency (optional but safe)
                renderFields();
                // Maintain selection?
                // activeFieldIndex = evt.newIndex;
                // selectField(activeFieldIndex); 
            }
        });

        // Save Button
        $('#save-form').click(function() {
            // update current active field properties before saving
            if(activeFieldIndex > -1) updateFieldDataFromPanel();

            $.easyAjax({
                url: "{{ route('customforms.update', $form->id) }}",
                type: "POST",
                container: ".builder-container",
                data: {
                    _token: "{{ csrf_token() }}",
                    _method: "PUT",
                    fields: JSON.stringify(currentFields)
                },
                success: function(response) {
                    // console.log(response);
                }
            });
        });

        // Property Panel Handlers
        $('#prop-label').on('input', function() { updateFieldData(); });
        $('#prop-placeholder').on('input', function() { updateFieldData(); });
        $('#prop-options').on('input', function() { updateFieldData(); });
        $('#prop-mapping').on('change', function() { updateFieldData(); });
        $('#prop-required').on('change', function() { updateFieldData(); });
        
        $('#delete-field').click(function() {
            if(activeFieldIndex > -1) {
                currentFields.splice(activeFieldIndex, 1);
                activeFieldIndex = -1;
                renderFields();
                $('#property-panel form').hide();
                $('#no-selection-msg').show();
                $('.field-properties').hide();
            }
        });
    });

    function addField(type, label, index) {
        // remove empty message if present
        $('.empty-msg').remove();

        const newField = {
            type: type,
            label: label,
            placeholder: '',
            required: false,
            options: (type === 'select' || type === 'radio') ? 'Option 1, Option 2' : '',
            mapping: ''
        };

        if (index !== undefined && index < currentFields.length) {
             currentFields.splice(index, 0, newField);
        } else {
             currentFields.push(newField);
        }
        
        renderFields();
        selectField(index !== undefined ? index : currentFields.length - 1);
    }

    function renderFields() {
        const canvas = document.getElementById('form-canvas');
        canvas.innerHTML = '';

        if (currentFields.length === 0) {
            canvas.innerHTML = '<div class="text-center text-muted p-5 empty-msg">Drag fields here to start building</div>';
            return;
        }

        currentFields.forEach((field, index) => {
            const el = document.createElement('div');
            el.className = 'form-field-item';
            if(index === activeFieldIndex) el.classList.add('active');
            
            // Build simple preview HTML
            let inputHtml = '';
            if(field.type === 'text' || field.type === 'email' || field.type === 'number' || field.type === 'date') {
                 inputHtml = `<input type="${field.type}" class="form-control" placeholder="${field.placeholder || field.label}" disabled>`;
            } else if (field.type === 'file') {
                 inputHtml = `<div class="custom-file"><input type="file" class="custom-file-input" disabled><label class="custom-file-label">Choose file...</label></div>`;
            } else if (field.type === 'textarea') {
                 inputHtml = `<textarea class="form-control" disabled>${field.placeholder || ''}</textarea>`;
            } else if (field.type === 'select') {
                 inputHtml = `<select class="form-control" disabled><option>Select...</option></select>`;
            } else if (field.type === 'checkbox' || field.type === 'radio') {
                 inputHtml = `<div class="p-2 border rounded bg-light text-muted">${field.type} options: ${field.options || 'None'}</div>`;
            }

            el.innerHTML = `
                <div class="d-flex justify-content-between mb-1">
                    <label class="f-w-500 mb-0">${field.label} ${field.required ? '<span class="text-red">*</span>' : ''}</label>
                    <span class="badge badge-light">${field.type}</span>
                </div>
                ${inputHtml}
                <div class="small text-muted mt-1" style="font-size:10px">${field.mapping ? 'Mapped to: ' + field.mapping : ''}</div>
            `;
            
            el.onclick = function() {
                selectField(index);
            };

            canvas.appendChild(el);
        });
    }

    function selectField(index) {
        activeFieldIndex = index;
        renderFields(); // highlight active

        const field = currentFields[index];
        
        // Show panel
        $('.field-properties').show();
        $('#property-panel form').show();
        $('#no-selection-msg').hide();

        // Populate values
        $('#prop-label').val(field.label);
        $('#prop-placeholder').val(field.placeholder);
        $('#prop-required').prop('checked', field.required);
        $('#prop-mapping').val(field.mapping);
        $('#prop-options').val(field.options);

        // Show/Hide options
        if(['select', 'radio', 'checkbox'].includes(field.type)) {
            $('#prop-options-group').show();
        } else {
            $('#prop-options-group').hide();
        }
    }

    function updateFieldData() {
        if (activeFieldIndex === -1) return;
        
        const field = currentFields[activeFieldIndex];
        field.label = $('#prop-label').val();
        field.placeholder = $('#prop-placeholder').val();
        field.required = $('#prop-required').is(':checked');
        field.mapping = $('#prop-mapping').val();
        
        if(['select', 'radio', 'checkbox'].includes(field.type)) {
             field.options = $('#prop-options').val(); // Save array or string? String is easier for UI, controller parses it if needed or keeps as string
        }

        renderFields(); // Re-render to show label changes
    }
    
    function updateFieldDataFromPanel() {
         // ensure current state is captured
         updateFieldData();
    }
</script>
@endpush
