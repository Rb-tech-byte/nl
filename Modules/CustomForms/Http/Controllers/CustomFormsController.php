<?php

namespace Modules\CustomForms\Http\Controllers;

use App\Http\Controllers\AccountBaseController;
use Illuminate\Http\Request;

use Modules\CustomForms\Models\CustomForm;
use Modules\CustomForms\Models\CustomFormField;
use App\Helper\Reply;
use Illuminate\Support\Str;

class CustomFormsController extends AccountBaseController
{
    public function __construct()
    {
        parent::__construct();
        $this->pageTitle = 'Custom Forms';
    }

    public function index()
    {
        $this->forms = CustomForm::latest()->get();
        return view('customforms::index', $this->data);
    }

    public function create()
    {
        $this->pageTitle = 'Create Custom Form';
        return view('customforms::create', $this->data);
    }

    public function store(Request $request)
    {
        $request->validate([
            'title' => 'required|string|max:255',
            'target_module' => 'nullable|string'
        ]);
        $form = new CustomForm();
        $form->company_id = auth()->user()->company_id;
        $form->title = $request->title;
        $form->description = $request->description;
        $form->target_module = $request->target_module;
        $form->status = 'active';
        $form->created_by = auth()->id();
        // Generate a public token automatically
        $form->public_token = Str::random(32);
        $form->save();

        return Reply::redirect(route('customforms.edit', $form->id), 'Form created successfully');
    }

    public function edit($id)
    {
        $this->pageTitle = 'Edit Custom Form';
        $this->form = CustomForm::with('fields')->findOrFail($id);
        return view('customforms::edit', $this->data);
    }

    public function update(Request $request, $id)
    {
        $form = CustomForm::findOrFail($id);
        
        // If updating basic settings
        if ($request->has('title')) {
            $form->update($request->only('title', 'description', 'status', 'target_module'));
        }
        
        // If updating fields
        if ($request->has('fields')) {
            $fields = $request->fields;
            if (is_string($fields)) {
                $fields = json_decode($fields, true);
            }

            // Sync fields: Delete all and create new (simplest for reordering/updates)
            $form->fields()->delete();

            foreach ($fields as $index => $fieldData) {
                $form->fields()->create([
                    'type' => $fieldData['type'],
                    'label' => $fieldData['label'] ?? 'Untitled Field',
                    'name' => isset($fieldData['name']) ? $fieldData['name'] : (Str::slug($fieldData['label'] ?? 'field') . '_' . Str::random(4)),
                    'placeholder' => $fieldData['placeholder'] ?? null,
                    'required' => filter_var($fieldData['required'] ?? false, FILTER_VALIDATE_BOOLEAN),
                    'options' => isset($fieldData['options']) ? (is_array($fieldData['options']) ? $fieldData['options'] : array_map('trim', explode(',', $fieldData['options']))) : null,
                    'mapping' => $fieldData['mapping'] ?? null,
                    'order' => $index + 1
                ]);
            }
            
            return Reply::success('Form saved successfully');
        }
        
        return Reply::success('Settings updated');
    }

    public function destroy($id)
    {
        $form = CustomForm::findOrFail($id);
        $form->delete();
        return Reply::success('Form deleted successfully');
    }

    public function submissions(\App\DataTables\SubmissionsDataTable $dataTable, $id)
    {
        $this->pageTitle = 'Form Submissions';
        // We set the form ID on the datatable instance
        $dataTable->setFormId($id);
        $this->form = $dataTable->getForm();
        return $dataTable->render('customforms::submissions', $this->data);
    }

    public function deleteSubmission($id)
    {
        \Modules\CustomForms\Models\CustomFormSubmission::destroy($id);
        return Reply::success('Submission deleted successfully');
    }
}
