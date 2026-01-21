@forelse($files as $file)
    <div class="col-md-3 col-sm-6 mb-4">
        <div class="card library-card border-0 b-shadow-4 overflow-hidden">
            <div class="position-relative">
                <img src="{{ $file->cover_image_url }}" class="card-img-top book-cover" alt="Cover" onerror="this.onerror=null;this.src='https://via.placeholder.com/200x300.png?text=No+Cover';">
                @if($file->category)
                    <span class="badge badge-dark position-absolute" style="top: 10px; right: 10px;">{{ $file->category }}</span>
                @endif
            </div>
            <div class="card-body d-flex flex-column">
                <h5 class="card-title text-truncate font-weight-bold" title="{{ $file->title }}">{{ $file->title ?? $file->filename }}</h5>
                <div class="card-text text-muted small line-clamp-3 mb-3 flex-grow-1">
                    {!! $file->description ?? '<i>No description</i>' !!}
                </div>
                
                <div class="d-flex justify-content-between align-items-center pt-2 border-top">
                    <!-- Download/View -->
                    <a href="{{ $file->file_url }}" target="_blank" class="btn btn-sm btn-danger text-white" title="Download"><i class="fa fa-download"></i> Download</a>
                    
                    @if(in_array('admin', user_roles()))
                         <div class="dropdown">
                            <button class="btn btn-sm btn-outline-secondary dropdown-toggle" type="button" data-toggle="dropdown">
                                Action
                            </button>
                            <div class="dropdown-menu dropdown-menu-right">
                                <a class="dropdown-item openRightModal" href="{{ route('research.library.edit', $file->id) }}"><i class="fa fa-edit mr-2"></i> Edit</a>
                                <a class="dropdown-item delete-file" href="javascript:;" data-id="{{ $file->id }}"><i class="fa fa-trash mr-2"></i> Delete</a>
                            </div>
                        </div>
                    @endif
                </div>
            </div>
            <div class="card-footer bg-light border-0 py-2">
                <small class="text-muted"><i class="fa fa-folder-open mr-1"></i> {{ $file->project->title ?? 'N/A' }}</small>
            </div>
        </div>
    </div>
@empty
    <div class="col-12 text-center py-5">
        <div class="text-muted">
            <i class="fa fa-book fa-4x mb-3"></i>
            <h5>Empty Library</h5>
            <p>No documents found.</p>
        </div>
    </div>
@endforelse

<div class="col-12 d-flex justify-content-center mt-3">
    {{ $files->links('pagination::bootstrap-4') }}
</div>

<script>
    $('body').on('click', '.delete-file', function() {
        var id = $(this).data('id');
        Swal.fire({
            title: "Are you sure?",
            text: "You will not be able to recover this file!",
            icon: 'warning',
            showCancelButton: true,
            focusConfirm: false,
            confirmButtonText: "Yes, delete it!",
            cancelButtonText: "Cancel",
            customClass: {
                confirmButton: 'btn btn-primary mr-3',
                cancelButton: 'btn btn-secondary'
            },
            showClass: {
                popup: 'swal2-noanimation',
                backdrop: 'swal2-noanimation'
            },
            buttonsStyling: false
        }).then((result) => {
            if (result.isConfirmed) {
                var url = "{{ route('research.library.destroy', ':id') }}";
                url = url.replace(':id', id);

                var token = "{{ csrf_token() }}";

                $.easyAjax({
                    type: 'POST',
                    url: url,
                    data: {'_token': token, '_method': 'DELETE'},
                    success: function (response) {
                        if (response.status == "success") {
                            window.location.reload();
                        }
                    }
                });
            }
        });
    });
</script>
