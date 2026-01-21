<?php

namespace App\Http\Controllers;

use App\Models\ServicePage;
use Illuminate\Http\Request;
use Illuminate\Support\Str;

class ServicePageController extends AccountBaseController
{
    public function __construct()
    {
        parent::__construct();
        $this->pageTitle = 'Service Pages';
    }

    public function index()
    {
        $this->services = ServicePage::orderBy('order')->get();
        return view('service-pages.index', $this->data);
    }

    public function create()
    {
        $this->pageTitle = 'Add Service Page';
        return view('service-pages.create', $this->data);
    }

    public function store(Request $request)
    {
        $request->validate([
            'title' => 'required|string|max:255',
            'short_description' => 'nullable|string',
            'content' => 'required|string',
            'icon' => 'nullable|string|max:50',
            'order' => 'nullable|integer',
        ]);

        $service = new ServicePage();
        $service->title = $request->title;
        $service->slug = $request->slug ?: Str::slug($request->title);
        $service->short_description = $request->short_description;
        $service->content = $request->content;
        $service->icon = $request->icon;
        $service->order = $request->order ?? 0;
        $service->is_active = $request->has('is_active');
        $service->show_on_homepage = $request->has('show_on_homepage');
        $service->save();

        return redirect()->route('service-pages.index')
            ->with('success', 'Service page created successfully.');
    }

    public function edit($id)
    {
        $this->pageTitle = 'Edit Service Page';
        $this->service = ServicePage::findOrFail($id);
        return view('service-pages.edit', $this->data);
    }

    public function update(Request $request, $id)
    {
        $request->validate([
            'title' => 'required|string|max:255',
            'short_description' => 'nullable|string',
            'content' => 'required|string',
            'icon' => 'nullable|string|max:50',
            'order' => 'nullable|integer',
        ]);

        $service = ServicePage::findOrFail($id);
        $service->title = $request->title;
        $service->slug = $request->slug ?: Str::slug($request->title);
        $service->short_description = $request->short_description;
        $service->content = $request->content;
        $service->icon = $request->icon;
        $service->order = $request->order ?? 0;
        $service->is_active = $request->has('is_active');
        $service->show_on_homepage = $request->has('show_on_homepage');
        $service->save();

        return redirect()->route('service-pages.index')
            ->with('success', 'Service page updated successfully.');
    }

    public function destroy($id)
    {
        $service = ServicePage::findOrFail($id);
        $service->delete();

        return redirect()->route('service-pages.index')
            ->with('success', 'Service page deleted successfully.');
    }

    public function updateOrder(Request $request)
    {
        $orders = $request->orders;
        
        foreach ($orders as $order) {
            ServicePage::where('id', $order['id'])
                ->update(['order' => $order['position']]);
        }

        return response()->json(['success' => true]);
    }
}
