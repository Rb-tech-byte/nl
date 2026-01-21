<div class="modal-header">
    <h5 class="modal-title">Add File to Library</h5>
    <button type="button" class="close" data-dismiss="modal" aria-hidden="true">×</button>
</div>
<div class="modal-body">
    <x-form id="save-library-file-form">
        <div class="row">
            <div class="col-md-12">
                <x-forms.select fieldId="research_project_id" fieldLabel="Project" fieldName="research_project_id" search="true">
                    @foreach($projects as $project)
                        <option value="{{ $project->id }}">{{ $project->title }}</option>
                    @endforeach
                </x-forms.select>
            </div>
            
            <div class="col-md-6">
                <x-forms.text fieldId="title" fieldLabel="Document Title" fieldName="title" fieldRequired="true" />
            </div>

            <div class="col-md-6">
                <x-forms.text fieldId="category" fieldLabel="Category / Shelf" fieldName="category" fieldPlaceholder="e.g. Reports, Blueprints" />
            </div>

            <div class="col-md-12">
                <div class="form-group my-3">
                    <x-forms.label fieldId="description" fieldLabel="Description" />
                    <div id="description"></div>
                    <textarea name="description" id="description_text" class="d-none"></textarea>
                </div>
            </div>

            <div class="col-md-6">
                 <x-forms.file allowedFileExtensions="pdf,doc,docx,xls,xlsx,zip,jpg,png" class="mr-0 mr-lg-2 mr-md-2" :fieldLabel="__('modules.projects.uploadFile')"
                    fieldName="file" fieldId="file" fieldRequired="true" />
            </div>

            <div class="col-md-6">
                 <x-forms.file allowedFileExtensions="jpg,png,jpeg" class="mr-0 mr-lg-2 mr-md-2" fieldLabel="Cover Image"
                    fieldName="cover_image" fieldId="cover_image" />
            </div>

        </div>
    </x-form>
</div>
<div class="modal-footer">
    <x-forms.button-cancel data-dismiss="modal" class="border-0 mr-3">Cancel</x-forms.button-cancel>
    <x-forms.button-primary id="save-library-file" icon="check">Save</x-forms.button-primary>
</div>

<script>
    $(document).ready(function() {
        quillImageLoad('#description');
        
        $('#save-library-file').click(function() {
            var note = document.getElementById('description').children[0].innerHTML;
            document.getElementById('description_text').value = note;

            const url = "{{ route('research.library.store') }}";

            $.easyAjax({
                url: url,
                container: '#save-library-file-form',
                type: "POST",
                file: true,
                disableButton: true,
                buttonSelector: "#save-library-file",
                data: $('#save-library-file-form').serialize(),
                success: function(response) {
                     if (response.status == 'success') {
                         if($(document).find('.modal.show').length) {
                             window.location.reload();
                         } else {
                             window.location.href = "{{ route('research.library.index') }}";
                         }
                    }
                }
            });
        });
    });
</script>
