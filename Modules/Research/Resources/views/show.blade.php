@extends('layouts.app')

@push('styles')
<style>
    .watermark-container {
        position: relative;
        min-height: 400px;
        background: #fff;
        padding: 20px;
        box-shadow: 0 0 10px rgba(0,0,0,0.05);
    }
    .watermark-overlay {
        position: absolute;
        top: 0; left: 0; width: 100%; height: 100%;
        display: flex;
        flex-wrap: wrap;
        justify-content: space-around;
        align-content: space-around;
        pointer-events: none;
        z-index: 10;
        overflow: hidden;
    }
    .watermark-text {
        color: rgba(0,0,0,0.1);
        font-size: 3rem;
        font-weight: bold;
        transform: rotate(-45deg);
        user-select: none;
        margin: 50px;
    }
    .blur-content {
         /* Optional: filter: blur(2px); if we want to restrict reading fully */
    }
</style>
@endpush

@section('content')

    <div class="content-wrapper">
        <div class="d-block d-lg-flex d-md-flex justify-content-between action-bar mb-3">
             <h2 class="heading-h2">{{ ucfirst($project->title) }}</h2>
             
             <div>
                 @if(in_array('admin', user_roles()) || user()->permission('edit_research') == 'all')
                    <x-forms.link-secondary :link="route('research.projects.edit', $project->id)" class="mr-2" icon="edit">
                        Edit Project
                    </x-forms.link-secondary>
                 @endif
                 
                 <button class="btn btn-primary" onclick="window.print()"><i class="fa fa-print"></i> Print / Save as PDF</button>
             </div>
        </div>

        <div class="row">
            <!-- Main Content (Preview) -->
            <div class="col-md-8">
                <div class="card bg-white border-0 b-shadow-4 mb-4">
                    <div class="card-header bg-white border-bottom-grey">
                        <h4 class="card-title">Project Progress Preview</h4>
                    </div>
                    <div class="card-body watermark-container">
                        @if(!$isPaid)
                            <div class="watermark-overlay">
                                @for($i=0; $i<20; $i++)
                                    <div class="watermark-text">DRAFT - UNPAID</div>
                                @endfor
                            </div>
                        @endif
                        
                        <div class="project-content">
                            {!! $project->project_content !!}
                        </div>
                    </div>
                </div>

                <!-- Comments -->
                <div class="card bg-white border-0 b-shadow-4">
                     <div class="card-header bg-white border-bottom-grey">
                        <h4 class="card-title">Comments & Reviews</h4>
                    </div>
                    <div class="card-body">
                        <div id="comments-list" class="mb-4" style="max-height: 300px; overflow-y: auto;">
                            @forelse($project->comments as $comment)
                                <div class="d-flex mb-3 border-bottom pb-2">
                                    <x-employee-image :user="$comment->user" />
                                    <div class="ml-3">
                                        <h6 class="mb-0">{{ $comment->user->name }} <small class="text-muted">{{ $comment->created_at->diffForHumans() }}</small></h6>
                                        <p>{{ $comment->comment }}</p>
                                    </div>
                                </div>
                            @empty
                                <div class="text-center">No comments yet.</div>
                            @endforelse
                        </div>
                        
                        <form id="comment-form">
                            <div class="form-group">
                                <textarea name="comment" class="form-control" rows="3" placeholder="Write a comment..."></textarea>
                            </div>
                            <button type="button" id="submit-comment" class="btn btn-primary">Post Comment</button>
                        </form>
                    </div>
                </div>
            </div>

            <!-- Sidebar (Info, Payments, Files) -->
            <div class="col-md-4">
                <!-- Status Card -->
                <div class="card bg-white border-0 b-shadow-4 mb-4">
                     <div class="card-header bg-white border-bottom-grey">
                        <h5 class="card-title">Project Details</h5>
                    </div>
                    <div class="card-body">
                        <p><strong>Status:</strong> <x-status :value="$project->status" color="blue" /></p>
                        <p><strong>Payment Status:</strong> 
                            <span class="badge badge-{{ $isPaid ? 'success' : 'danger' }}">{{ ucfirst($project->payment_status) }}</span>
                        </p>
                        @if($project->price > 0)
                            <p><strong>Price:</strong> {{ currency_format($project->price, $project->currency_id) }}</p>
                            
                            @if(!$isPaid && in_array('client', user_roles()))
                                <div class="alert alert-warning mt-2">
                                    Payment is pending. <br>
                                    <a href="#" id="pay-now-btn" class="btn btn-sm btn-success mt-2">Pay Now</a>
                                    <!-- Integrate real payment link if available, e.g. via Invoice -->
                                </div>
                            @endif
                        @endif
                    </div>
                </div>

                <!-- Files (Deliverables) -->
                <div class="card bg-white border-0 b-shadow-4 mb-4">
                     <div class="card-header bg-white border-bottom-grey d-flex justify-content-between align-items-center">
                        <h5 class="card-title mb-0">Files & Deliverables</h5>
                        @if(in_array('admin', user_roles()))
                             <button class="btn btn-sm btn-secondary" onclick="$('#file-upload-modal').modal('show')"><i class="fa fa-plus"></i></button>
                        @endif
                    </div>
                    <div class="card-body">
                        <ul class="list-group list-group-flush">
                            @forelse($project->files as $file)
                                <li class="list-group-item d-flex justify-content-between align-items-center">
                                    <div class="text-truncate" style="max-width: 70%;">
                                        <i class="fa fa-file"></i> {{ $file->filename }}
                                    </div>
                                    @if($isPaid || !$file->download_requires_payment || in_array('admin', user_roles()))
                                        <a href="{{ route('research.projects.download', [$project->id, $file->id]) }}" class="btn btn-sm btn-info"><i class="fa fa-download"></i></a>
                                    @else
                                        <button class="btn btn-sm btn-light" disabled title="Payment Required"><i class="fa fa-lock"></i></button>
                                    @endif
                                </li>
                            @empty
                                <li class="list-group-item">No files uploaded.</li>
                            @endforelse
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- File Upload Modal -->
    <div class="modal fade" id="file-upload-modal" tabindex="-1" role="dialog" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Upload File</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <form id="file-upload-form" enctype="multipart/form-data">
                        @csrf
                        <div class="form-group">
                            <label>Select File</label>
                            <input type="file" name="file" class="form-control-file" required>
                        </div>
                    </form>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-primary" id="upload-file-btn">Upload</button>
                </div>
            </div>
        </div>
    </div>

    <script>
        $(document).ready(function() {
            // Comment Submit
            $('#submit-comment').click(function() {
                var url = "{{ route('research.projects.comment', $project->id) }}";
                $.easyAjax({
                    url: url,
                    container: '#comment-form',
                    type: "POST",
                    data: $('#comment-form').serialize(),
                    success: function(response) {
                        if(response.status == 'success') {
                            location.reload(); // Simple reload for now
                        }
                    }
                });
            });

            // File Upload
            $('#upload-file-btn').click(function() {
                var url = "{{ route('research.projects.file', $project->id) }}";
                var formData = new FormData(document.getElementById('file-upload-form'));
                
                $.ajax({
                    url: url,
                    type: "POST",
                    data: formData,
                    processData: false,
                    contentType: false,
                    success: function(response) {
                         if(response.status == 'success') {
                            location.reload(); 
                        } else {
                            // handle error
                        }
                    } // Add error handling
                });
            });

            // Pay Now
            $('#pay-now-btn').click(function(e) {
                e.preventDefault();
                var url = "{{ route('research.payment.process', $project->id) }}";
                $.easyAjax({
                    url: url,
                    type: "POST",
                    data: {_token: '{{ csrf_token() }}'},
                    success: function(response) {
                        if(response.status == 'success') {
                            window.location.href = response.url;
                        }
                    }
                });
            });
        });
    </script>
@endsection
