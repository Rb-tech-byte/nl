<?php

namespace Modules\CustomForms\Http\Controllers;

use Illuminate\Routing\Controller;
use Illuminate\Http\Request;

use Modules\CustomForms\Models\CustomForm;
use Modules\CustomForms\Models\CustomFormSubmission;

class CustomFormPublicController extends Controller
{
    public function publicView($token)
    {
        $form = CustomForm::where('public_token', $token)->where('status', 'active')->with('fields')->firstOrFail();
        return view('customforms::public.show', compact('form'));
    }

    public function publicSubmit(Request $request, $token)
    {
        $form = CustomForm::where('public_token', $token)->where('status', 'active')->firstOrFail();
        
        // Basic Validation (Enhance later)
        $rules = [];
        foreach($form->fields as $field) {
            if($field->required) {
                $rules[$field->name] = 'required';
            }
        }
        
        if(!empty($rules)) {
            $request->validate($rules);
        }

        // Store Submission
        $submission = new CustomFormSubmission();
        $submission->company_id = $form->company_id;
        $submission->custom_form_id = $form->id;
        
        $data = $request->except(['_token']);

        // Handle File Uploads
        foreach ($form->fields as $field) {
            if ($field->type == 'file' && $request->hasFile($field->name)) {
                $file = $request->file($field->name);
                $filename = time() . '_' . $file->getClientOriginalName();
                $path = $file->storeAs('custom-forms/' . $form->id, $filename, 'public'); // or 's3' depending on setup
                
                // Store path or URL in data
                $data[$field->name] = $path;
            }
        }

        $submission->data = $data;
        $submission->save();

        if ($request->ajax()) {
            return response()->json(['status' => 'success', 'message' => 'Form submitted successfully', 'redirect' => route('customforms.public.success', $token)]);
        }
        
        return redirect()->route('customforms.public.success', $token);
    }
    public function publicSuccess($token)
    {
        $form = CustomForm::where('public_token', $token)->firstOrFail();
        return view('customforms::public.success', compact('form'));
    }
}
