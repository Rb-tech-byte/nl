@props([
    'icon' => 'fas fa-inbox',
    'title' => 'No data found',
    'message' => 'There are no items to display at the moment.',
    'actionText' => null,
    'actionLink' => null,
])

<div class="empty-state">
    <div class="empty-state-icon">
        <i class="{{ $icon }}"></i>
    </div>
    
    <h3 class="empty-state-title">{{ $title }}</h3>
    <p class="empty-state-message">{{ $message }}</p>
    
    @if($actionText && $actionLink)
        <a href="{{ $actionLink }}" class="btn-modern btn-primary-modern btn-lg">
            <i class="fas fa-plus"></i>
            <span>{{ $actionText }}</span>
        </a>
    @endif
    
    {{ $slot }}
</div>
