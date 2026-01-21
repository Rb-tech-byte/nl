<div {{ $attributes->merge(['class' => 'modern-card p-0']) }}>
    @if ($title)
        <div class="px-4 pt-4 pb-0 d-flex justify-content-between align-items-center">
             <h4 class="f-18 font-weight-bold text-darkest-grey mb-0">{!! $title !!}</h4>
             @if(isset($action))
                 <div>{!! $action !!}</div>
             @endif
        </div>
    @endif

    @if ($padding === 'false')
        <div class="card-body p-0 {{ $otherClasses }}">
            {{ $slot }}
        </div>
    @else
        <div @class([
            'card-body', 'px-4 pb-4 pt-4 save-content',
            $otherClasses
        ])>
            {{ $slot }}
        </div>
    @endif
</div>
