<?php

namespace App\Http\Controllers;

use App\Models\Objective;
use Illuminate\Http\Request;

class ObjectiveController extends AccountBaseController
{
    public function __construct()
    {
        parent::__construct();
        $this->pageTitle = 'Objectives';
    }

    public function index()
    {
        $this->objectives = Objective::orderBy('order')->get();
        return view('objectives.index', $this->data);
    }

    public function create()
    {
        $this->pageTitle = 'Add Objective';
        return view('objectives.create', $this->data);
    }

    public function store(Request $request)
    {
        $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'required|string',
            'content' => 'nullable|string',
            'icon' => 'nullable|string|max:50',
            'order' => 'nullable|integer',
        ]);

        $objective = new Objective();
        $objective->title = $request->title;
        $objective->description = $request->description;
        $objective->content = $request->content;
        $objective->icon = $request->icon;
        $objective->order = $request->order ?? 0;
        $objective->is_active = $request->has('is_active');
        $objective->show_on_homepage = $request->has('show_on_homepage');
        $objective->save();

        return redirect()->route('objectives.index')
            ->with('success', 'Objective created successfully.');
    }

    public function edit($id)
    {
        $this->pageTitle = 'Edit Objective';
        $this->objective = Objective::findOrFail($id);
        return view('objectives.edit', $this->data);
    }

    public function update(Request $request, $id)
    {
        $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'required|string',
            'content' => 'nullable|string',
            'icon' => 'nullable|string|max:50',
            'order' => 'nullable|integer',
        ]);

        $objective = Objective::findOrFail($id);
        $objective->title = $request->title;
        $objective->description = $request->description;
        $objective->content = $request->content;
        $objective->icon = $request->icon;
        $objective->order = $request->order ?? 0;
        $objective->is_active = $request->has('is_active');
        $objective->show_on_homepage = $request->has('show_on_homepage');
        $objective->save();

        return redirect()->route('objectives.index')
            ->with('success', 'Objective updated successfully.');
    }

    public function destroy($id)
    {
        $objective = Objective::findOrFail($id);
        $objective->delete();

        return redirect()->route('objectives.index')
            ->with('success', 'Objective deleted successfully.');
    }

    public function updateOrder(Request $request)
    {
        $orders = $request->orders;
        
        foreach ($orders as $order) {
            Objective::where('id', $order['id'])
                ->update(['order' => $order['position']]);
        }

        return response()->json(['success' => true]);
    }
}
