<?php

namespace Modules\Research\Http\Controllers;

use App\Http\Controllers\AccountBaseController;
use Modules\Research\Entities\ResearchProject;
use Modules\Research\Entities\ResearchProjectFile;
use Illuminate\Http\Request;
use App\Helper\Reply;
use App\Helper\Files;
use Illuminate\Support\Facades\DB;

class ResearchFileLibraryController extends AccountBaseController
{
    public function __construct()
    {
        parent::__construct();
        $this->pageTitle = 'Research Library';
    }

    public function index(Request $request)
    {
        $this->projects = ResearchProject::all(); // For filter dropdown if needed
        
        $query = ResearchProjectFile::with('project')
            ->join('research_projects', 'research_projects.id', '=', 'research_project_files.research_project_id')
            ->select('research_project_files.*');

        if (in_array('client', user_roles())) {
            $query->where('research_projects.client_id', user()->id);
        }
        // Employee logic similar to projects visibility
        
        if ($request->search) {
            $query->where(function($q) use ($request) {
                $q->where('research_project_files.title', 'like', '%'.$request->search.'%')
                  ->orWhere('research_project_files.description', 'like', '%'.$request->search.'%')
                  ->orWhere('research_project_files.filename', 'like', '%'.$request->search.'%');
            });
        }

        if ($request->category && $request->category != 'all') {
             $query->where('research_project_files.category', $request->category);
        }

        $this->files = $query->paginate(12);
        
        // Get categories for filter
        $this->categories = ResearchProjectFile::distinct('category')->pluck('category')->filter();

        if ($request->ajax()) {
            return view('research::library.components.files_grid', $this->data);
        }

        return view('research::library.index', $this->data);
    }

    public function create()
    {
        $this->projects = ResearchProject::all(); // Should filter by perm
         if (in_array('client', user_roles())) {
             // Clients usually don't upload to library directly? But broadly asking:
             // "admin managed with CUD options" - User Request.
             // Implies mainly Admin manages. Clients View.
         }
         
        if (request()->ajax()) {
            return view('research::library.ajax.create', $this->data);
        }

        return view('research::library.create', $this->data);
    }

    public function store(Request $request)
    {
        $request->validate([
            'research_project_id' => 'required',
            'title' => 'required',
            'file' => 'required|file', // Actual document
            'cover_image' => 'nullable|image'
        ]);

        $file = new ResearchProjectFile();
        $file->research_project_id = $request->research_project_id;
        $file->title = $request->title;
        $file->description = $request->description;
        $file->category = $request->category ?? 'General';
        $file->user_id = user()->id;

        // Upload Document
        if ($request->hasFile('file')) {
            $file->filename = $request->file('file')->getClientOriginalName();
            $file->hashname = Files::uploadLocalOrS3($request->file('file'), 'research-files/' . $request->research_project_id);
            $file->size = $request->file('file')->getSize();
        }

        // Upload Cover
        if ($request->hasFile('cover_image')) {
             $file->cover_image = Files::uploadLocalOrS3($request->file('cover_image'), 'research-files/' . $request->research_project_id);
        }

        $file->save();

        return Reply::success('File added to library successfully.');
    }

    public function edit($id)
    {
        $this->file = ResearchProjectFile::findOrFail($id);
        $this->projects = ResearchProject::all();

        if (request()->ajax()) {
            return view('research::library.ajax.edit', $this->data);
        }

        return view('research::library.edit', $this->data);
    }

    public function update(Request $request, $id)
    {
        $file = ResearchProjectFile::findOrFail($id);
        
        $request->validate([
            'title' => 'required',
            'cover_image' => 'nullable|image'
        ]);

        $file->title = $request->title;
        $file->description = $request->description;
        $file->category = $request->category;
        
        if ($request->hasFile('cover_image')) {
             $deletePath = 'research-files/' . $file->research_project_id . '/' . $file->cover_image;
             // Optional: Delete old cover? Files::deleteFile($file->cover_image, ...);
             $file->cover_image = Files::uploadLocalOrS3($request->file('cover_image'), 'research-files/' . $file->research_project_id);
        }

        $file->save();

        return Reply::success('File updated successfully.');
    }

    public function destroy($id)
    {
        $file = ResearchProjectFile::findOrFail($id);
        // Delete files from storage?
        // Files::deleteFile($file->hashname, 'research-files/'.$file->research_project_id);
        $file->delete();
        return Reply::success('File deleted.');
    }
}
