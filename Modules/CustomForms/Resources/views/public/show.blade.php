<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ $form->title }}</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/4.6.0/css/bootstrap.min.css">
    <style>
        body { background: #f4f6f9; padding: 40px 0; }
        .form-container { max-width: 800px; margin: 0 auto; background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
        .form-header { margin-bottom: 20px; border-bottom: 1px solid #eee; padding-bottom: 10px; }
        .form-description { color: #666; margin-bottom: 20px; white-space: pre-wrap; }
    </style>
</head>
<body>
    <div class="container">
        <div class="form-container">
            <div class="form-header">
                <h2>{{ $form->title }}</h2>
            </div>
            @if($form->description)
                <div class="form-description">{{ $form->description }}</div>
            @endif

            @if(session('success'))
                <div class="alert alert-success">{{ session('success') }}</div>
            @else
                <form action="{{ route('customforms.public.submit', $form->public_token) }}" method="POST" enctype="multipart/form-data">
                    @csrf
                    
                    @foreach($form->fields as $field)
                        <div class="form-group">
                            <label class="font-weight-bold">{{ $field->label }} @if($field->required) <span class="text-danger">*</span> @endif</label>
                            
                            @if($field->type == 'text' || $field->type == 'email' || $field->type == 'number' || $field->type == 'date')
                                <input type="{{ $field->type }}" name="{{ $field->name }}" class="form-control" placeholder="{{ $field->placeholder }}" {{ $field->required ? 'required' : '' }}>
                            
                            @elseif($field->type == 'textarea')
                                <textarea name="{{ $field->name }}" class="form-control" rows="3" placeholder="{{ $field->placeholder }}" {{ $field->required ? 'required' : '' }}></textarea>
                            
                            @elseif($field->type == 'select')
                                <select name="{{ $field->name }}" class="form-control" {{ $field->required ? 'required' : '' }}>
                                    <option value="">Select...</option>
                                    @if($field->options)
                                        @foreach($field->options as $option)
                                            <option value="{{ trim($option) }}">{{ trim($option) }}</option>
                                        @endforeach
                                    @endif
                                </select>
                            
                            @elseif($field->type == 'radio')
                                @if($field->options)
                                    @foreach($field->options as $option)
                                        <div class="form-check">
                                            <input class="form-check-input" type="radio" name="{{ $field->name }}" value="{{ trim($option) }}">
                                            <label class="form-check-label">{{ trim($option) }}</label>
                                        </div>
                                    @endforeach
                                @endif
                            
                            @elseif($field->type == 'checkbox')
                                @if($field->options)
                                    @foreach($field->options as $option)
                                        <div class="form-check">
                                            <input class="form-check-input" type="checkbox" name="{{ $field->name }}[]" value="{{ trim($option) }}">
                                            <label class="form-check-label">{{ trim($option) }}</label>
                                        </div>
                                    @endforeach
                                @endif
                                
                            @elseif($field->type == 'file')
                                <input type="file" name="{{ $field->name }}" class="form-control-file" {{ $field->required ? 'required' : '' }}>
                            @endif
                        </div>
                    @endforeach

                    <div class="form-group mt-4">
                        <button type="submit" class="btn btn-primary btn-lg btn-block">Submit</button>
                    </div>
                </form>
            @endif
        </div>
    </div>
</body>
</html>
