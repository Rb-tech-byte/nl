@extends('layouts.app')

@section('content')
<div class="content-wrapper">
    <div class="row">
        <div class="col-sm-12">
            <div class="card">
                <div class="card-header">
                    <h4 class="card-title">Create New Custom Form</h4>
                </div>
                <div class="card-body">
                    <form action="{{ route('customforms.store') }}" method="POST" id="save-custom-form-data-form">
                        @csrf
                        <div class="form-group">
                            <label for="title" class="required">Form Title</label>
                            <input type="text" name="title" id="title" class="form-control" required placeholder="e.g. Contact Us Form">
                        </div>
                        
                        <div class="form-group">
                            <label for="description">Description</label>
                            <textarea name="description" id="description" class="form-control" rows="3" placeholder="Description visible to users"></textarea>
                        </div>
                        
                        <div class="form-group">
                            <label for="target_module">Primary Target Module (Optional)</label>
                            <select name="target_module" id="target_module" class="form-control">
                                <option value="">None (Generic / Mixed)</option>
                                <option value="lead">Lead</option>
                                <option value="ticket">Ticket</option>
                                <option value="client">Client</option>
                            </select>
                            <small class="form-text text-muted">Select a module if this form primarily creates records for that module.</small>
                        </div>
                        
                        <div class="form-group text-right">
                            <a href="{{ route('customforms.index') }}" class="btn btn-secondary mr-2">Cancel</a>
                            <button type="button" id="save-custom-form" class="btn btn-primary">Create & Open Builder</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection

@push('scripts')
<script>
    $('#save-custom-form').click(function () {
        $.easyAjax({
            url: "{{ route('customforms.store') }}",
            container: '#save-custom-form-data-form',
            type: "POST",
            redirect: true,
            data: $('#save-custom-form-data-form').serialize()
        })
    });
</script>
@endpush
