@props([
    'title' => '',
    'icon' => null,
    'collapsible' => false,
    'collapsed' => false,
])

<div class="widget-card fade-in">
    <div class="widget-card-header">
        <h3 class="widget-card-title">
            @if($icon)
                <i class="{{ $icon }}"></i>
            @endif
            <span>{{ $title }}</span>
        </h3>
        
        <div class="widget-card-actions">
            {{ $actions ?? '' }}
            
            @if($collapsible)
                <button type="button" class="btn-modern btn-sm btn-secondary-modern toggle-widget" data-collapsed="{{ $collapsed ? 'true' : 'false' }}">
                    <i class="fas fa-chevron-{{ $collapsed ? 'down' : 'up' }}"></i>
                </button>
            @endif
        </div>
    </div>
    
    <div class="widget-card-body" style="{{ $collapsed ? 'display: none;' : '' }}">
        {{ $slot }}
    </div>
    
    @if(isset($footer))
        <div class="widget-card-footer">
            {{ $footer }}
        </div>
    @endif
</div>

@push('scripts')
<script>
    document.addEventListener('DOMContentLoaded', function() {
        document.querySelectorAll('.toggle-widget').forEach(button => {
            button.addEventListener('click', function() {
                const widget = this.closest('.widget-card');
                const body = widget.querySelector('.widget-card-body');
                const icon = this.querySelector('i');
                const isCollapsed = this.dataset.collapsed === 'true';
                
                if (isCollapsed) {
                    body.style.display = 'block';
                    icon.classList.remove('fa-chevron-down');
                    icon.classList.add('fa-chevron-up');
                    this.dataset.collapsed = 'false';
                } else {
                    body.style.display = 'none';
                    icon.classList.remove('fa-chevron-up');
                    icon.classList.add('fa-chevron-down');
                    this.dataset.collapsed = 'true';
                }
            });
        });
    });
</script>
@endpush
