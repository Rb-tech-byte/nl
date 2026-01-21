<?php

namespace Modules\Research\Http\Controllers;

use App\Http\Controllers\AccountBaseController;
use Illuminate\Http\Request;
use Modules\Research\Entities\ResearchProject;
use Modules\Research\Entities\ResearchProjectComment;
use Modules\Research\Entities\ResearchProjectFile;
use App\Helper\Reply;
use App\Models\User;
use App\Helper\Files;
use Illuminate\Support\Facades\Storage;

class ResearchController extends AccountBaseController
{
    public function __construct()
    {
        parent::__construct();
        $this->pageTitle = 'Research Projects';
        $this->middleware(function ($request, $next) {
            abort_403(!in_array('research', $this->user->modules));
            return $next($request);
        });
    }

    public function index()
    {
        $this->projects = ResearchProject::with('client')
            ->when(in_array('client', user_roles()), function($q) {
                return $q->where('client_id', user()->id);
            })
            ->get();
            
        return view('research::index', $this->data);
    }

    public function create()
    {
        $this->addPermission = user()->permission('add_research');
        abort_403($this->addPermission != 'all');

        $this->clients = User::allClients();
        return view('research::create', $this->data);
    }

    public function store(Request $request)
    {
        $request->validate([
            'title' => 'required',
            'client_id' => 'required',
            'status' => 'required',
            'price' => 'nullable|numeric'
        ]);

        $data = $request->all();
        $data['user_id'] = user()->id;
        $data['company_id'] = company()->id;
        
        ResearchProject::create($data);

        return Reply::redirect(route('research.projects.index'), 'Project created successfully.');
    }

    public function show($id)
    {
        $this->project = ResearchProject::with(['comments.user', 'files.uploader', 'client'])->findOrFail($id);
        
        // Permission Check
        $viewPermission = user()->permission('view_research');
        abort_403(!($viewPermission == 'all' || ($viewPermission == 'owned' && $this->project->client_id == user()->id)));

        $this->isPaid = $this->project->payment_status == 'paid';
        
        return view('research::show', $this->data);
    }

    public function edit($id)
    {
        $this->project = ResearchProject::findOrFail($id);
        $this->clients = User::allClients();
        return view('research::edit', $this->data);
    }

    public function update(Request $request, $id)
    {
        $project = ResearchProject::findOrFail($id);
        $project->update($request->all());

        return Reply::redirect(route('research.projects.index'), 'Project updated successfully.');
    }

    public function destroy($id)
    {
        ResearchProject::destroy($id);
        return Reply::success('Deleted successfully.');
    }

    // --- Custom Methods ---

    public function storeComment(Request $request, $id)
    {
        $project = ResearchProject::findOrFail($id);
        
        ResearchProjectComment::create([
            'research_project_id' => $id,
            'user_id' => user()->id,
            'comment' => $request->comment,
            'type' => 'general'
        ]);

        return Reply::successWithData('Comment added', ['data' => '']); // Or return HTML to append
    }

    public function storeFile(Request $request, $id)
    {
        if ($request->hasFile('file')) {
            $file = $request->file('file');
            $filename = Files::uploadLocalOrS3($file, 'research-files/' . $id);
            
            ResearchProjectFile::create([
                'research_project_id' => $id,
                'user_id' => user()->id,
                'filename' => $file->getClientOriginalName(),
                'hashname' => $filename,
                'size' => $file->getSize(),
                'download_requires_payment' => true // Default secure
            ]);
            return Reply::success('File uploaded');
        }
        return Reply::error('File not found');
    }

    public function downloadFile($id, $fileId)
    {
        $project = ResearchProject::findOrFail($id);
        $file = ResearchProjectFile::findOrFail($fileId);

        // Security Check
        if ($file->download_requires_payment && $project->payment_status != 'paid' && in_array('client', user_roles())) {
            abort(403, 'Payment required to download this file.');
        }

        return download_local_s3($file, 'research-files/' . $id . '/' . $file->hashname);
    }
}
