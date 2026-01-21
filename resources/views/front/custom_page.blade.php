@extends('layouts.landing')

@section('title', $page->seo_title ?? $page->title)

@push('styles')
<style>
    .page-header h1 { font-weight: 700; }
    .content-body img { max-width: 100%; height: auto; border-radius: 8px; margin: 20px 0; }
    .content-body iframe { max-width: 100%; }
    .video-container iframe { width: 100%; height: 400px; border-radius: 8px; }
    .ql-align-center { text-align: center; }
    .ql-align-right { text-align: right; }
</style>
@endpush

@section('content')

    <!-- Header Section (Optional Image) -->
    @if($page->header_image)
    <div class="page-header" style="background-image: url('{{ $page->image_url }}'); background-size: cover; background-position: center; padding: 100px 0; position: relative;">
        <div class="overlay" style="background: rgba(0,0,0,0.5); position: absolute; top: 0; left: 0; right: 0; bottom: 0;"></div>
        <div class="container position-relative z-1 text-center text-white">
            <h1>{{ $page->title }}</h1>
        </div>
    </div>
    @else
    <div class="page-header bg-dark text-white py-5">
        <div class="container text-center">
            <h1>{{ $page->title }}</h1>
        </div>
    </div>
    @endif

    <!-- Content Section -->
    <div class="container my-5">
        <div class="row">
            @if($page->template == 'right-sidebar')
                <div class="col-lg-8 page-content">
                     @if($page->video_embed)
                        <div class="mb-4 video-container">
                            {!! $page->video_embed !!}
                        </div>
                    @endif
                    <div class="content-body">
                        {!! $page->content !!}
                    </div>
                </div>
                <div class="col-lg-4">
                    <div class="sidebar bg-light p-4 rounded">
                        <h4>Navigation</h4>
                        <ul class="list-unstyled">
                            @foreach($frontMenu as $menu)
                                <li><a href="{{ route('front.page', $menu->slug) }}">{{ $menu->title }}</a></li>
                            @endforeach
                        </ul>
                    </div>
                </div>
            @elseif($page->template == 'full')
                <div class="col-12 page-content">
                     @if($page->video_embed)
                        <div class="mb-4 video-container text-center">
                            {!! $page->video_embed !!}
                        </div>
                    @endif
                    <div class="content-body">
                        {!! $page->content !!}
                    </div>
                </div>
            @else
                <!-- Default (Centered, readable width) -->
                 <div class="col-lg-8 offset-lg-2 page-content">
                     @if($page->video_embed)
                        <div class="mb-4 video-container">
                            {!! $page->video_embed !!}
                        </div>
                    @endif
                    <div class="content-body">
                        {!! $page->content !!}
                    </div>
                </div>
            @endif
        </div>
    </div>

@endsection
