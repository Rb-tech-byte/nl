@extends('layouts.app')

@section('content')
<div class="content-wrapper">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="mb-0">Edit Objective</h2>
            <p class="text-muted">Update objective information</p>
        </div>
        <a href="{{ route('objectives.index') }}" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left"></i> Back to Objectives
        </a>
    </div>

    <form action="{{ route('objectives.update', $objective->id) }}" method="POST">
        @csrf
        @method('PUT')
        
        <div class="row">
            <div class="col-lg-8">
                <div class="card shadow-sm mb-4">
                    <div class="card-header bg-white">
                        <h5 class="mb-0">Objective Information</h5>
                    </div>
                    <div class="card-body">
                        <div class="mb-3">
                            <label for="title" class="form-label">Title <span class="text-danger">*</span></label>
                            <input type="text" class="form-control @error('title') is-invalid @enderror" 
                                   id="title" name="title" value="{{ old('title', $objective->title) }}" required>
                            @error('title')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>

                        <div class="mb-3">
                            <label for="description" class="form-label">Short Description <span class="text-danger">*</span></label>
                            <textarea class="form-control @error('description') is-invalid @enderror" 
                                      id="description" name="description" rows="2" required>{{ old('description', $objective->description) }}</textarea>
                            @error('description')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>

                        <div class="mb-3">
                            <label for="content" class="form-label">Full Content</label>
                            <textarea class="form-control @error('content') is-invalid @enderror" 
                                      id="content" name="content" rows="10">{{ old('content', $objective->content) }}</textarea>
                            @error('content')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-lg-4">
                <div class="card shadow-sm mb-4">
                    <div class="card-header bg-white"><h5 class="mb-0">Settings</h5></div>
                    <div class="card-body">
                        <div class="form-check form-switch mb-3">
                            <input class="form-check-input" type="checkbox" id="is_active" name="is_active" 
                                   {{ old('is_active', $objective->is_active) ? 'checked' : '' }}>
                            <label class="form-check-label" for="is_active"><strong>Active</strong></label>
                        </div>
                        <div class="form-check form-switch">
                            <input class="form-check-input" type="checkbox" id="show_on_homepage" name="show_on_homepage"
                                   {{ old('show_on_homepage', $objective->show_on_homepage) ? 'checked' : '' }}>
                            <label class="form-check-label" for="show_on_homepage"><strong>Show on Homepage</strong></label>
                        </div>
                    </div>
                </div>

                <div class="card shadow-sm mb-4">
                    <div class="card-header bg-white"><h5 class="mb-0">Display</h5></div>
                    <div class="card-body">
                        <div class="mb-3">
                            <label for="icon" class="form-label">Icon</label>
                            <input type="text" class="form-control" id="icon" name="icon" value="{{ old('icon', $objective->icon) }}">
                            <small class="text-muted"><a href="https://icons.getbootstrap.com/" target="_blank">Browse Icons</a></small>
                            <div id="icon-preview" class="mt-2 text-center" style="{{ $objective->icon ? '' : 'display: none;' }}">
                                <i class="bi bi-{{ $objective->icon }} display-4 text-primary"></i>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label for="order" class="form-label">Order</label>
                            <input type="number" class="form-control" id="order" name="order" value="{{ old('order', $objective->order) }}" min="0">
                        </div>
                    </div>
                </div>

                <div class="card shadow-sm mb-4">
                    <div class="card-header bg-white"><h5 class="mb-0">Information</h5></div>
                    <div class="card-body">
                        <p class="small mb-1"><strong>Created:</strong> {{ $objective->created_at->format('M d, Y H:i') }}</p>
                        <p class="small mb-0"><strong>Last Updated:</strong> {{ $objective->updated_at->format('M d, Y H:i') }}</p>
                    </div>
                </div>

                <div class="card shadow-sm">
                    <div class="card-body">
                        <button type="submit" class="btn btn-primary w-100 mb-2">
                            <i class="bi bi-check-circle"></i> Update Objective
                        </button>
                        <a href="{{ route('objectives.index') }}" class="btn btn-outline-secondary w-100">Cancel</a>
                    </div>
                </div>
            </div>
        </div>
    </form>
</div>

@push('scripts')
<script src="https://cdn.ckeditor.com/ckeditor5/35.4.0/classic/ckeditor.js"></script>
<script>
document.getElementById('icon').addEventListener('input', function(e) {
    const iconName = e.target.value.trim();
    const preview = document.getElementById('icon-preview');
    const iconElement = preview.querySelector('i');
    if (iconName) {
        iconElement.className = `bi bi-${iconName} display-4 text-primary`;
        preview.style.display = 'block';
    } else {
        preview.style.display = 'none';
    }
});

ClassicEditor.create(document.querySelector('#content')).catch(error => console.error(error));
</script>
@endpush

<style>
.ck-editor__editable {
    min-height: 300px;
}

.form-check-input:checked {
    background-color: #667eea;
    border-color: #667eea;
}

.card {
    border: none;
    border-radius: 10px;
}

.card-header {
    border-bottom: 2px solid #f1f3f5;
    padding: 1rem 1.5rem;
}
</style>
@endsection
