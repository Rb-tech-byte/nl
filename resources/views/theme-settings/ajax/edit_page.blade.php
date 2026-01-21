<div class="modal-header">
    <h5 class="modal-title" id="modelHeading">Edit Custom Page</h5>
    <button type="button"  class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">×</span></button>
</div>
<div class="modal-body">
    <x-form id="editPageForm" method="PUT">
        <div class="row">
            <div class="col-md-12">
                <x-forms.text fieldLabel="Title" fieldName="title" fieldId="title" fieldRequired="true" :fieldValue="$page->title"/>
            </div>
            <div class="col-md-12">
                <x-forms.text fieldLabel="Slug" fieldName="slug" fieldId="slug" fieldRequired="true" :fieldValue="$page->slug"/>
            </div>
             <div class="col-md-12">
                <div class="form-group my-3">
                    <x-forms.label fieldId="description" fieldLabel="Content">
                    </x-forms.label>
                    <div id="page_content_editor_edit" style="height: 300px">{!! $page->content !!}</div>
                    <textarea name="content" id="page_content_edit" class="d-none">{{ $page->content }}</textarea>
                </div>
            </div>
             <div class="col-md-6">
                <x-forms.select fieldId="template" fieldLabel="Template Layout" fieldName="template">
                    <option value="default" @if($page->template == 'default') selected @endif>Default</option>
                    <option value="full" @if($page->template == 'full') selected @endif>Full Width</option>
                    <option value="right-sidebar" @if($page->template == 'right-sidebar') selected @endif>Right Sidebar</option>
                </x-forms.select>
            </div>
             <div class="col-md-6">
                 <x-forms.file allowedFileExtensions="png jpg jpeg" class="mr-0 mr-lg-2 mr-md-2" fieldLabel="Header Image" fieldName="header_image"
                    fieldId="header_image" :fieldValue="$page->image_url" />
            </div>
             <div class="col-md-12">
                 <x-forms.text fieldLabel="Video Embed URL / Iframe" fieldName="video_embed" fieldId="video_embed" :fieldValue="$page->video_embed"/>
            </div>
            <div class="col-md-12">
                <h5 class="mb-3 mt-3">SEO Settings</h5>
            </div>
             <div class="col-md-12">
                <x-forms.text fieldLabel="SEO Title" fieldName="seo_title" fieldId="seo_title" :fieldValue="$page->seo_title"/>
            </div>
             <div class="col-md-12">
                <x-forms.textarea fieldLabel="SEO Description" fieldName="seo_description" fieldId="seo_description" :fieldValue="$page->seo_description"/>
            </div>
        </div>
    </x-form>
</div>
<div class="modal-footer">
    <x-forms.button-cancel data-dismiss="modal" class="border-0 mr-3">@lang('app.cancel')</x-forms.button-cancel>
    <x-forms.button-primary id="update-page" icon="check">@lang('app.update')</x-forms.button-primary>
</div>

<script>
    var quillPageEdit = new Quill('#page_content_editor_edit', {
        modules: {
            toolbar: [
                [{ header: [1, 2, 3, 4, 5, false] }],
                [{ 'list': 'ordered'}, { 'list': 'bullet' }],
                ['bold', 'italic', 'underline', 'strike'],
                ['image', 'code-block', 'link', 'video'],
                [{ 'align': [] }],
                ['clean']
            ]
        },
        placeholder: 'Enter page content...',
        theme: 'snow'
    });

    $('#update-page').click(function () {
        var content = document.getElementById('page_content_editor_edit').children[0].innerHTML;
        document.getElementById('page_content_edit').value = content;

        $.easyAjax({
            url: "{{ route('theme-settings.page.update', $page->id) }}",
            container: '#editPageForm',
            type: "POST",
            disableButton: true,
            buttonSelector: "#update-page",
            file: true,
            data: $('#editPageForm').serialize(),
            success: function (response) {
                if (response.status == "success") {
                     window.location.reload();
                }
            }
        });
    });
</script>
