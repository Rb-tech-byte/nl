@extends('layouts.app')

@section('content')
<div class="content-wrapper">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="mb-0">Objectives</h2>
            <p class="text-muted">Manage your organizational objectives</p>
        </div>
        <a href="{{ route('objectives.create') }}" class="btn btn-primary">
            <i class="bi bi-plus-circle"></i> Add New Objective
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
            @if($objectives->count() > 0)
                <div class="table-responsive">
                    <table class="table table-hover align-middle" id="objectivesTable">
                        <thead class="table-light">
                            <tr>
                                <th width="50"><i class="bi bi-grip-vertical"></i></th>
                                <th>Title</th>
                                <th>Description</th>
                                <th width="100">Order</th>
                                <th width="120">Status</th>
                                <th width="120">Homepage</th>
                                <th width="150" class="text-end">Actions</th>
                            </tr>
                        </thead>
                        <tbody id="sortable-objectives">
                            @foreach($objectives as $objective)
                            <tr data-id="{{ $objective->id }}">
                                <td class="handle" style="cursor: move;">
                                    <i class="bi bi-grip-vertical text-muted"></i>
                                </td>
                                <td>
                                    <div class="d-flex align-items-center">
                                        @if($objective->icon)
                                            <i class="bi bi-{{ $objective->icon }} fs-4 me-2 text-primary"></i>
                                        @endif
                                        <strong>{{ $objective->title }}</strong>
                                    </div>
                                </td>
                                <td>
                                    <small class="text-muted">{{ Str::limit($objective->description, 60) }}</small>
                                </td>
                                <td>
                                    <span class="badge bg-secondary">{{ $objective->order }}</span>
                                </td>
                                <td>
                                    @if($objective->is_active)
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
                                    @if($objective->show_on_homepage)
                                        <span class="badge bg-info">
                                            <i class="bi bi-house"></i> Shown
                                        </span>
                                    @else
                                        <span class="badge bg-light text-dark">Hidden</span>
                                    @endif
                                </td>
                                <td class="text-end">
                                    <div class="btn-group" role="group">
                                        <a href="{{ route('objectives.edit', $objective->id) }}" 
                                           class="btn btn-sm btn-outline-secondary"
                                           title="Edit">
                                            <i class="bi bi-pencil"></i>
                                        </a>
                                        <button type="button" 
                                                class="btn btn-sm btn-outline-danger" 
                                                onclick="deleteObjective({{ $objective->id }})"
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
                    <i class="bi bi-bullseye display-1 text-muted"></i>
                    <h4 class="mt-3">No Objectives Yet</h4>
                    <p class="text-muted">Create your first objective to get started</p>
                    <a href="{{ route('objectives.create') }}" class="btn btn-primary mt-2">
                        <i class="bi bi-plus-circle"></i> Add Objective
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
const el = document.getElementById('sortable-objectives');
if (el) {
    const sortable = Sortable.create(el, {
        handle: '.handle',
        animation: 150,
        onEnd: function (evt) {
            const orders = [];
            document.querySelectorAll('#sortable-objectives tr').forEach((row, index) => {
                orders.push({
                    id: row.dataset.id,
                    position: index + 1
                });
            });

            fetch('{{ route("objectives.update-order") }}', {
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
function deleteObjective(id) {
    if (confirm('Are you sure you want to delete this objective? This action cannot be undone.')) {
        const form = document.getElementById('deleteForm');
        form.action = `/account/objectives/${id}`;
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
