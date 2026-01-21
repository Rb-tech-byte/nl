@extends('layouts.app')

@section('content')
<div class="content-wrapper">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="mb-0">Service Pages</h2>
            <p class="text-muted">Manage your website service pages</p>
        </div>
        <a href="{{ route('service-pages.create') }}" class="btn btn-primary">
            <i class="bi bi-plus-circle"></i> Add New Service
        </a>
    </div>

    @if(session('success'))
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="bi bi-check-circle me-2"></i>{{ session('success') }}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    @endif

    <div class="card shadow-sm">
        <div class="card-body">
            @if($services->count() > 0)
                <div class="table-responsive">
                    <table class="table table-hover align-middle" id="servicesTable">
                        <thead class="table-light">
                            <tr>
                                <th width="50"><i class="bi bi-grip-vertical"></i></th>
                                <th>Title</th>
                                <th>Slug</th>
                                <th width="100">Order</th>
                                <th width="120">Status</th>
                                <th width="120">Homepage</th>
                                <th width="150" class="text-end">Actions</th>
                            </tr>
                        </thead>
                        <tbody id="sortable-services">
                            @foreach($services as $service)
                            <tr data-id="{{ $service->id }}">
                                <td class="handle" style="cursor: move;">
                                    <i class="bi bi-grip-vertical text-muted"></i>
                                </td>
                                <td>
                                    <div class="d-flex align-items-center">
                                        @if($service->icon)
                                            <i class="bi bi-{{ $service->icon }} fs-4 me-2 text-primary"></i>
                                        @endif
                                        <div>
                                            <strong>{{ $service->title }}</strong>
                                            @if($service->short_description)
                                                <br><small class="text-muted">{{ Str::limit($service->short_description, 60) }}</small>
                                            @endif
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <code>{{ $service->slug }}</code>
                                </td>
                                <td>
                                    <span class="badge bg-secondary">{{ $service->order }}</span>
                                </td>
                                <td>
                                    @if($service->is_active)
                                        <span class="badge bg-success">
                                            <i class="bi bi-check-circle"></i> Active
                                        </span>
                                    @else
                                        <span class="badge bg-secondary">
                                            <i class="bi bi-x-circle"></i> Inactive
                                        </span>
                                    @endif
                                </td>
                                <td>
                                    @if($service->show_on_homepage)
                                        <span class="badge bg-info">
                                            <i class="bi bi-house"></i> Shown
                                        </span>
                                    @else
                                        <span class="badge bg-light text-dark">Hidden</span>
                                    @endif
                                </td>
                                <td class="text-end">
                                    <div class="btn-group" role="group">
                                        <a href="{{ route('front.service', $service->slug) }}" 
                                           class="btn btn-sm btn-outline-primary" 
                                           target="_blank"
                                           title="View">
                                            <i class="bi bi-eye"></i>
                                        </a>
                                        <a href="{{ route('service-pages.edit', $service->id) }}" 
                                           class="btn btn-sm btn-outline-secondary"
                                           title="Edit">
                                            <i class="bi bi-pencil"></i>
                                        </a>
                                        <button type="button" 
                                                class="btn btn-sm btn-outline-danger" 
                                                onclick="deleteService({{ $service->id }})"
                                                title="Delete">
                                            <i class="bi bi-trash"></i>
                                        </button>
                                    </div>
                                </td>
                            </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>
            @else
                <div class="text-center py-5">
                    <i class="bi bi-inbox display-1 text-muted"></i>
                    <h4 class="mt-3">No Services Yet</h4>
                    <p class="text-muted">Create your first service page to get started</p>
                    <a href="{{ route('service-pages.create') }}" class="btn btn-primary mt-2">
                        <i class="bi bi-plus-circle"></i> Add Service
                    </a>
                </div>
            @endif
        </div>
    </div>
</div>

<!-- Delete Form -->
<form id="deleteForm" method="POST" style="display: none;">
    @csrf
    @method('DELETE')
</form>

@push('scripts')
<script src="https://cdn.jsdelivr.net/npm/sortablejs@latest/Sortable.min.js"></script>
<script>
// Sortable functionality
const el = document.getElementById('sortable-services');
if (el) {
    const sortable = Sortable.create(el, {
        handle: '.handle',
        animation: 150,
        onEnd: function (evt) {
            const orders = [];
            document.querySelectorAll('#sortable-services tr').forEach((row, index) => {
                orders.push({
                    id: row.dataset.id,
                    position: index + 1
                });
            });

            fetch('{{ route("service-pages.update-order") }}', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    'X-CSRF-TOKEN': '{{ csrf_token() }}'
                },
                body: JSON.stringify({ orders: orders })
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    // Show success message
                    const alert = document.createElement('div');
                    alert.className = 'alert alert-success alert-dismissible fade show';
                    alert.innerHTML = '<i class="bi bi-check-circle me-2"></i>Order updated successfully!<button type="button" class="btn-close" data-bs-dismiss="alert"></button>';
                    document.querySelector('.content-wrapper').insertBefore(alert, document.querySelector('.card'));
                    setTimeout(() => alert.remove(), 3000);
                }
            });
        }
    });
}

// Delete function
function deleteService(id) {
    if (confirm('Are you sure you want to delete this service? This action cannot be undone.')) {
        const form = document.getElementById('deleteForm');
        form.action = `/account/service-pages/${id}`;
        form.submit();
    }
}
</script>
@endpush

<style>
.handle {
    cursor: move;
}

.sortable-ghost {
    opacity: 0.4;
    background: #f8f9fa;
}

.btn-group .btn {
    border-radius: 0;
}

.btn-group .btn:first-child {
    border-top-left-radius: 0.25rem;
    border-bottom-left-radius: 0.25rem;
}

.btn-group .btn:last-child {
    border-top-right-radius: 0.25rem;
    border-bottom-right-radius: 0.25rem;
}

.table tbody tr:hover {
    background-color: #f8f9fa;
}
</style>
@endsection
