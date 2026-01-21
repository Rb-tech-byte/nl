@extends('layouts.landing')

@section('content')
<div class="header-spacer" style="height: 80px;"></div>
<section class="kb-section py-5">
    <div class="container">
        <div class="text-center mb-5">
            <h2 class="font-weight-bold mb-3" style="color: var(--primary-color);">Knowledge Base</h2>
            <p class="text-muted">Find answers to your questions and resources.</p>
            <div class="row justify-content-center mt-4">
                <div class="col-md-6">
                    <form action="{{ route('public.knowledge_base') }}" method="GET">
                        <div class="input-group mb-3 shadow-sm rounded-pill">
                            <input type="text" class="form-control border-0 rounded-pill-left pl-4" name="search" style="height: 50px;" placeholder="Search for articles..." value="{{ request('search') }}">
                            <div class="input-group-append">
                                <button class="btn btn-primary-custom rounded-pill-right px-4" type="submit">Search</button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <div class="row">
             @forelse($articles as $article)
             <div class="col-md-6 mb-4">
                 <div class="card h-100 border-0 shadow-sm hover-lift">
                     <div class="card-body">
                         <h5 class="card-title font-weight-bold mb-2">
                             <a href="#" class="text-dark text-decoration-none">{{ $article->heading }}</a>
                         </h5>
                         @if(isset($article->knowledgebasecategory))
                         <span class="badge badge-primary opacity-50 mb-3">{{ $article->knowledgebasecategory->name }}</span>
                         @endif
                         <div class="text-muted small">
                             {!! Str::limit(strip_tags($article->description ?? ''), 200) !!}
                         </div>
                     </div>
                 </div>
             </div>
             @empty
             <div class="col-12 text-center py-5">
                 <div class="text-muted display-4 mb-3"><i class="fa fa-folder-open-o"></i></div>
                 <p class="text-muted h5">No articles found matching your search.</p>
             </div>
             @endforelse
        </div>
    </div>
</section>

<style>
.hover-lift { transition: all 0.2s; }
.hover-lift:hover { transform: translateY(-3px); box-shadow: 0 10px 20px rgba(0,0,0,0.05)!important; }
.rounded-pill-left { border-top-left-radius: 50px!important; border-bottom-left-radius: 50px!important; }
.rounded-pill-right { border-top-right-radius: 50px!important; border-bottom-right-radius: 50px!important; }
</style>
@endsection
