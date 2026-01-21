@extends('layouts.landing')

@section('title', $objective->title . ' - NL Consultants Tanzania')

@push('styles')
<style>
.objective-detail-hero {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    padding: 100px 0 60px;
    color: white;
}

.objective-detail-content {
    padding: 60px 0;
}

.content-wrapper {
    background: white;
    border-radius: 16px;
    padding: 40px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.08);
}

.sidebar-objective {
    background: #f7fafc;
    border-radius: 16px;
    padding: 30px;
    position: sticky;
    top: 100px;
}

.sidebar-objective h5 {
    font-weight: 700;
    margin-bottom: 20px;
    color: #2d3748;
}

.sidebar-objective-item {
    padding: 12px 16px;
    margin-bottom: 10px;
    border-radius: 8px;
    transition: all 0.3s ease;
    display: flex;
    align-items: center;
    gap: 12px;
    text-decoration: none;
    color: #4a5568;
}

.sidebar-objective-item:hover {
    background: white;
    color: #667eea;
    transform: translateX(5px);
    text-decoration: none;
}

.sidebar-objective-item.active {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
}

.sidebar-objective-item i {
    font-size: 20px;
    width: 24px;
}

.objective-icon-large {
    width: 80px;
    height: 80px;
    background: rgba(255,255,255,0.2);
    border-radius: 16px;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    font-size: 40px;
    margin-bottom: 20px;
}

.content-wrapper h2 {
    color: #2d3748;
    font-weight: 700;
    margin-bottom: 20px;
}

.content-wrapper p {
    color: #4a5568;
    line-height: 1.8;
    margin-bottom: 16px;
}
</style>
@endpush

@section('content')
<!-- Hero Section -->
<section class="objective-detail-hero">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-8">
                <div class="objective-icon-large">
                    <i class="bi bi-{{ $objective->icon ?? 'bullseye' }}"></i>
                </div>
                <h1>{{ $objective->title }}</h1>
                <p class="lead">{{ $objective->description }}</p>
            </div>
        </div>
    </div>
</section>

<!-- Content Section -->
<section class="objective-detail-content">
    <div class="container">
        <div class="row">
            <div class="col-lg-8 mb-4">
                <div class="content-wrapper">
                    <h2>About This Objective</h2>
                    {!! $objective->content !!}
                </div>
            </div>

            <div class="col-lg-4">
                <div class="sidebar-objective">
                    <h5>All Objectives</h5>
                    @foreach($allObjectives as $obj)
                        <a href="{{ route('front.objective', $obj->slug) }}" 
                           class="sidebar-objective-item {{ $obj->id == $objective->id ? 'active' : '' }}">
                            <i class="bi bi-{{ $obj->icon ?? 'bullseye' }}"></i>
                            <span>{{ $obj->title }}</span>
                        </a>
                    @endforeach
                </div>
            </div>
        </div>
    </div>
</section>
@endsection
