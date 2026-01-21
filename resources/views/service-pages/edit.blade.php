@extends('layouts.app')

@section('content')
<div class="content-wrapper">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="mb-0">Edit Service</h2>
            <p class="text-muted">Update service page information</p>
        </div>
        <div>
            <a href="{{ route('front.service', $service->slug) }}" class="btn btn-outline-primary me-2" target="_blank">
                <i class="bi bi-eye"></i> Preview
            </a>
            <a href="{{ route('service-pages.index') }}" class="btn btn-outline-secondary">
                <i class="bi bi-arrow-left"></i> Back to Services
            </a>
        </div>
    </div>

    <form action="{{ route('service-pages.update', $service->id) }}" method="POST">
        @csrf
        @method('PUT')
        
        <div class="row">
            <!-- Main Content -->
            <div class="col-lg-8">
                <div class="card shadow-sm mb-4">
                    <div class="card-header bg-white">
                        <h5 class="mb-0">Service Information</h5>
                    </div>
                    <div class="card-body">
                        <!-- Title -->
                        <div class="mb-3">
                            <label for="title" class="form-label">Service Title <span class="text-danger">*</span></label>
                            <input type="text" 
                                   class="form-control @error('title') is-invalid @enderror" 
                                   id="title" 
                                   name="title" 
                                   value="{{ old('title', $service->title) }}" 
                                   required
                                   placeholder="e.g., Research Consultation Services">
                            @error('title')
                                <div class="invalid-feedback">{{ $message }}</div>
                            @enderror
                        </div>

                        <!-- Slug -->
                        <div class="mb-3">
                            <label for="slug" class="form-label">URL Slug</label>
                            <div class="input-group">
                                <span class="input-group-text">/services/</span>
                                <input type="text" 
                                       class="form-control @error('slug') is-invalid @enderror" 
                                       id="slug" 
                                       name="slug" 
                                       value="{{ old('slug', $service->slug) }}"
                                       placeholder="research-consultation">
                            </div>
                            <small class="text-muted">Changing this will break existing links</small>
                            @error('slug')
                                <div class="invalid-feedback d-block">{{ $message }}</div>
                            @enderror
                        </div>

                        <!-- Short Description -->
                        <div class="mb-3">
                            <label for="short_description" class="form-label">Short Description</label>
                            <textarea class="form-control @error('short_description') is-invalid @enderror" 
                                      id="short_description" 
                                      name="short_description" 
                                      rows="2"
                                      placeholder="Brief description shown on homepage (1-2 sentences)">{{ old('short_description', $service->short_description) }}</textarea>
                            @error('short_description')
                                <div class="invalid-feedback">{{ $message }}</div>
                            @enderror
                        </div>

                        <!-- Content -->
                        <div class="mb-3">
                            <label for="content" class="form-label">Full Content <span class="text-danger">*</span></label>
                            <textarea class="form-control @error('content') is-invalid @enderror" 
                                      id="content" 
                                      name="content" 
                                      rows="15"
                                      required>{{ old('content', $service->content) }}</textarea>
                            <small class="text-muted">You can use HTML for formatting</small>
                            @error('content')
                                <div class="invalid-feedback">{{ $message }}</div>
                            @enderror
                        </div>
                    </div>
                </div>
            </div>

            <!-- Sidebar -->
            <div class="col-lg-4">
                <!-- Publish Settings -->
                <div class="card shadow-sm mb-4">
                    <div class="card-header bg-white">
                        <h5 class="mb-0">Publish Settings</h5>
                    </div>
                    <div class="card-body">
                        <div class="form-check form-switch mb-3">
                            <input class="form-check-input" 
                                   type="checkbox" 
                                   id="is_active" 
                                   name="is_active" 
                                   {{ old('is_active', $service->is_active) ? 'checked' : '' }}>
                            <label class="form-check-label" for="is_active">
                                <strong>Active</strong>
                                <br><small class="text-muted">Make this service visible on the website</small>
                            </label>
                        </div>

                        <div class="form-check form-switch">
                            <input class="form-check-input" 
                                   type="checkbox" 
                                   id="show_on_homepage" 
                                   name="show_on_homepage"
                                   {{ old('show_on_homepage', $service->show_on_homepage) ? 'checked' : '' }}>
                            <label class="form-check-label" for="show_on_homepage">
                                <strong>Show on Homepage</strong>
                                <br><small class="text-muted">Display in homepage services section</small>
                            </label>
                        </div>
                    </div>
                </div>

                <!-- Display Settings -->
                <div class="card shadow-sm mb-4">
                    <div class="card-header bg-white">
                        <h5 class="mb-0">Display Settings</h5>
                    </div>
                    <div class="card-body">
                        <!-- Icon -->
                        <div class="mb-3">
                            <label for="icon" class="form-label">Icon</label>
                            <input type="text" 
                                   class="form-control @error('icon') is-invalid @enderror" 
                                   id="icon" 
                                   name="icon" 
                                   value="{{ old('icon', $service->icon) }}"
                                   placeholder="e.g., book, bar-chart, people">
                            <small class="text-muted">
                                <a href="https://icons.getbootstrap.com/" target="_blank">Browse Bootstrap Icons</a>
                            </small>
                            @error('icon')
                                <div class="invalid-feedback">{{ $message }}</div>
                            @enderror
                            
                            <!-- Icon Preview -->
                            <div id="icon-preview" class="mt-2 text-center" style="{{ $service->icon ? '' : 'display: none;' }}">
                                <i class="bi bi-{{ $service->icon }} display-4 text-primary"></i>
                                <p class="small text-muted mt-1">Icon Preview</p>
                            </div>
                        </div>

                        <!-- Order -->
                        <div class="mb-3">
                            <label for="order" class="form-label">Display Order</label>
                            <input type="number" 
                                   class="form-control @error('order') is-invalid @enderror" 
                                   id="order" 
                                   name="order" 
                                   value="{{ old('order', $service->order) }}"
                                   min="0">
                            <small class="text-muted">Lower numbers appear first</small>
                            @error('order')
                                <div class="invalid-feedback">{{ $message }}</div>
                            @enderror
                        </div>
                    </div>
                </div>

                <!-- Meta Information -->
                <div class="card shadow-sm mb-4">
                    <div class="card-header bg-white">
                        <h5 class="mb-0">Information</h5>
                    </div>
                    <div class="card-body">
                        <p class="small mb-1"><strong>Created:</strong> {{ $service->created_at->format('M d, Y H:i') }}</p>
                        <p class="small mb-0"><strong>Last Updated:</strong> {{ $service->updated_at->format('M d, Y H:i') }}</p>
                    </div>
                </div>

                <!-- Action Buttons -->
                <div class="card shadow-sm">
                    <div class="card-body">
                        <button type="submit" class="btn btn-primary w-100 mb-2">
                            <i class="bi bi-check-circle"></i> Update Service
                        </button>
                        <a href="{{ route('service-pages.index') }}" class="btn btn-outline-secondary w-100">
                            <i class="bi bi-x-circle"></i> Cancel
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </form>
</div>

@push('scripts')
<script src="https://cdn.ckeditor.com/ckeditor5/35.4.0/classic/ckeditor.js"></script>
<script>
// Auto-generate slug from title (optional for edit)
document.getElementById('title').addEventListener('input', function(e) {
    // Only auto-generate if user hasn't manually changed slug
    const slugField = document.getElementById('slug');
    if (!slugField.dataset.manuallyEdited) {
        const slug = e.target.value
            .toLowerCase()
            .replace(/[^a-z0-9]+/g, '-')
            .replace(/^-+|-+$/g, '');
        slugField.value = slug;
    }
});

// Mark slug as manually edited
document.getElementById('slug').addEventListener('input', function() {
    this.dataset.manuallyEdited = 'true';
});

// Icon preview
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

// Initialize CKEditor
ClassicEditor
    .create(document.querySelector('#content'), {
        toolbar: ['heading', '|', 'bold', 'italic', 'link', 'bulletedList', 'numberedList', '|', 'blockQuote', 'insertTable', '|', 'undo', 'redo'],
        heading: {
            options: [
                { model: 'paragraph', title: 'Paragraph', class: 'ck-heading_paragraph' },
                { model: 'heading2', view: 'h2', title: 'Heading 2', class: 'ck-heading_heading2' },
                { model: 'heading3', view: 'h3', title: 'Heading 3', class: 'ck-heading_heading3' },
                { model: 'heading4', view: 'h4', title: 'Heading 4', class: 'ck-heading_heading4' }
            ]
        }
    })
    .catch(error => {
        console.error(error);
    });
</script>
@endpush

<style>
.ck-editor__editable {
    min-height: 400px;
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
