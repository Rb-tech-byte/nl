<div {{ $attributes->merge(['class' => 'modern-widget-card']) }}>
    <div class="d-block">
        <h5 class="modern-widget-title">{{ $title }}
            @if (!is_null($info))
                <i class="fa fa-question-circle text-muted ml-1" style="font-size: 11px;" data-toggle="popover" data-placement="top" data-content="{{ $info }}" data-html="true" data-trigger="hover"></i>
            @endif
        </h5>
        <div class="">
            <span class="modern-widget-value" id="{{ $widgetId }}">{{ $value }}</span>
        </div>
    </div>
    <div class="modern-widget-icon">
        <i class="fa fa-{{ $icon }}"></i>
    </div>
</div>
