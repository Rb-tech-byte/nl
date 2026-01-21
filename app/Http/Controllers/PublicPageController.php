<?php

namespace App\Http\Controllers;

use App\Models\Product;
use App\Models\ProductCategory;
use App\Models\KnowledgeBase;
use App\Models\Company;
use Illuminate\Http\Request;

class PublicPageController extends Controller
{
    public function __construct()
    {
        parent::__construct();
        // Middleware to share frontMenu is handled in FrontController/Controller? 
        // We might need to handle it here or ensure Controller does it.
    }

    public function services()
    {
        // Fetch all products EXCEPT Consultation (those are for booking)
        // Services/Products are for ordering
        $consultationCategory = ProductCategory::where('category_name', 'Consultation')->first();
        $products = Product::with('category');
        
        if ($consultationCategory) {
            $products = $products->where('category_id', '!=', $consultationCategory->id);
        }
        
        $products = $products->get();
        
        return view('front.services.index', compact('products'));
    }

    public function consultation()
    {
        // Fetch consultation packages
        $category = ProductCategory::where('category_name', 'Consultation')->first();
        $products = Product::with('category');
        
        if ($category) {
            $products = $products->where('category_id', $category->id);
        }
        
        $products = $products->get();

        return view('front.consultation.index', compact('products'));
    }

    public function knowledgeBase(Request $request)
    {
        $articles = KnowledgeBase::with('knowledgebasecategory');
        
        if ($request->search) {
            $articles->where('heading', 'like', '%' . $request->search . '%');
        }
        
        $articles = $articles->get();
        
        return view('front.knowledge_base.index', compact('articles'));
    }

    public function orders()
    {
        // Public Orders page - maybe Explain how to order or show generic order info
        // Or if logged in, redirect to account orders?
        


        return view('front.orders.index');
    }
}
