@props([
    'title' => '',
    'value' => '0',
    'icon' => 'fas fa-chart-line',
    'color' => 'primary',
    'trend' => null,
    'trendDirection' => 'up',
    'link' => null,
])

<div class="stat-card fade-in">
    <div class="stat-card-header">
        <div class="stat-card-icon {{ $color }}">
            <i class="{{ $icon }}"></i>
        </div>
    </div>
    
    <div class="stat-card-value">{{ $value }}</div>
    <div class="stat-card-label">{{ $title }}</div>
    
    @if($trend)
        <div class="stat-card-trend {{ $trendDirection }}">
            <i class="fas fa-arrow-{{ $trendDirection === 'up' ? 'up' : 'down' }}"></i>
            <span>{{ $trend }}</span>
        </div>
    @endif
    
    @if($link)
        <a href="{{ $link }}" class="stretched-link"></a>
    @endif
</div>

@push('styles')
<style>
    .stretched-link::after {
        position: absolute;
        top: 0;
        right: 0;
        bottom: 0;
        left: 0;
        z-index: 1;
        content: "";
    }
</style>
@endpush
