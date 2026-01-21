<div class="col-lg-12">
    <h4 class="mb-3 mt-3">Landing Page Settings</h4>
</div>

<div class="col-lg-12">
    <div class="form-group">
        <label class="f-14 text-dark-grey mb-12" for="hero_heading">Hero Heading</label>
        <input type="text" name="hero_heading" id="hero_heading" class="form-control height-35 f-14" value="{{ $landingPageSetting->hero_heading ?? '' }}">
    </div>
</div>

<div class="col-lg-12">
    <div class="form-group">
        <label class="f-14 text-dark-grey mb-12" for="hero_text">Hero Text</label>
        <div id="hero_text_editor">{!! $landingPageSetting->hero_text ?? '' !!}</div>
        <textarea name="hero_text" id="hero_text" class="d-none">{{ $landingPageSetting->hero_text ?? '' }}</textarea>
    </div>
</div>

<div class="col-lg-6">
    <div class="form-group">
        <label class="f-14 text-dark-grey mb-12" for="hero_button_text">Hero Button Text</label>
        <input type="text" name="hero_button_text" id="hero_button_text" class="form-control height-35 f-14" value="{{ $landingPageSetting->hero_button_text ?? '' }}">
    </div>
</div>

<div class="col-lg-6">
    <div class="form-group">
        <label class="f-14 text-dark-grey mb-12" for="hero_button_link">Hero Button Link</label>
        <input type="text" name="hero_button_link" id="hero_button_link" class="form-control height-35 f-14" value="{{ $landingPageSetting->hero_button_link ?? '' }}">
    </div>
</div>

<div class="col-lg-12 mt-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h4 class="mb-0">Custom Pages / Menu Items</h4>
        <a href="javascript:;" onclick="addPage()" class="btn btn-primary btn-sm rounded"><i class="fa fa-plus"></i> Add New Page</a>
    </div>

    <div class="table-responsive">
        <x-table class="table-bordered table-hover">
            <x-slot name="thead">
                <th>Title</th>
                <th>Slug</th>
                <th>Template</th>
                <th class="text-right">Action</th>
            </x-slot>
            @forelse($frontCustomPages as $page)
                <tr>
                    <td>{{ $page->title }}</td>
                    <td>{{ $page->slug }}</td>
                    <td>{{ ucfirst($page->template) }}</td>
                    <td class="text-right">
                        <div class="task_view">
                            <a href="javascript:;" onclick="editPage({{ $page->id }})" class="task_view_more d-flex align-items-center justify-content-center">
                                <i class="fa fa-edit icons mr-2"></i>  @lang('app.edit')
                            </a>
                        </div>
                         <div class="task_view mt-1">
                            <a href="javascript:;" onclick="deletePage({{ $page->id }})" class="task_view_more d-flex align-items-center justify-content-center text-danger">
                                <i class="fa fa-trash icons mr-2"></i>  @lang('app.delete')
                            </a>
                        </div>
                    </td>
                </tr>
            @empty
                <tr>
                    <td colspan="4">No custom pages created.</td>
                </tr>
            @endforelse
        </x-table>
    </div>
</div>

<script>
    function addPage() {
        var url = "{{ route('theme-settings.page.create') }}";
        $(MODAL_LG + ' ' + MODAL_HEADING).html('...');
        $.ajaxModal(MODAL_LG, url);
    }

    function editPage(id) {
        var url = "{{ route('theme-settings.page.edit', ':id') }}";
        url = url.replace(':id', id);
        $(MODAL_LG + ' ' + MODAL_HEADING).html('...');
        $.ajaxModal(MODAL_LG, url);
    }

    function deletePage(id) {
        Swal.fire({
            title: "@lang('messages.sweetAlertTitle')",
            text: "@lang('messages.recoverRecord')",
            icon: 'warning',
            showCancelButton: true,
            focusConfirm: false,
            confirmButtonText: "@lang('messages.confirmDelete')",
            cancelButtonText: "@lang('app.cancel')",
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
                var url = "{{ route('theme-settings.page.delete', ':id') }}";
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
    }
</script>
