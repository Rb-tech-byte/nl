@extends('layouts.app')

@section('filter-section')
@endsection

@push('styles')
<style>
    .token-card {
        background: var(--card-bg, #ffffff);
        border: 1px solid var(--border-color, #e8eef3);
        border-radius: 12px;
        padding: 24px;
        margin-bottom: 20px;
        transition: all 0.3s ease;
    }

    .token-card:hover {
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        border-color: var(--primary-color, #0066ff);
    }

    .token-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 16px;
        padding-bottom: 16px;
        border-bottom: 1px solid var(--border-color, #e8eef3);
    }

    .token-name {
        font-size: 18px;
        font-weight: 600;
        color: var(--text-primary, #1a1a1a);
    }

    .token-status {
        padding: 4px 12px;
        border-radius: 12px;
        font-size: 12px;
        font-weight: 600;
    }

    .token-status.active {
        background: rgba(0, 200, 81, 0.15);
        color: #00c851;
    }

    .token-status.expired {
        background: rgba(255, 68, 68, 0.15);
        color: #ff4444;
    }

    .token-info {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 16px;
        margin-bottom: 16px;
    }

    .token-info-item {
        display: flex;
        flex-direction: column;
    }

    .token-info-label {
        font-size: 12px;
        color: var(--text-secondary, #6c757d);
        margin-bottom: 4px;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .token-info-value {
        font-size: 14px;
        color: var(--text-primary, #1a1a1a);
        font-weight: 500;
    }

    .token-actions {
        display: flex;
        gap: 8px;
        justify-content: flex-end;
    }

    .btn-revoke {
        padding: 8px 16px;
        background: rgba(255, 68, 68, 0.15);
        border: 1px solid #ff4444;
        border-radius: 6px;
        color: #ff4444;
        font-size: 13px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.2s ease;
    }

    .btn-revoke:hover {
        background: #ff4444;
        color: white;
    }

    .stats-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 20px;
        margin-bottom: 30px;
    }

    .stat-card {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border-radius: 12px;
        padding: 24px;
        color: white;
    }

    .stat-card.green {
        background: linear-gradient(135deg, #00c851 0%, #007e33 100%);
    }

    .stat-card.orange {
        background: linear-gradient(135deg, #ffbb33 0%, #ff8800 100%);
    }

    .stat-card.red {
        background: linear-gradient(135deg, #ff4444 0%, #cc0000 100%);
    }

    .stat-value {
        font-size: 36px;
        font-weight: 700;
        margin-bottom: 8px;
    }

    .stat-label {
        font-size: 14px;
        opacity: 0.9;
    }

    .generate-section {
        background: var(--card-bg, #ffffff);
        border: 2px dashed var(--border-color, #e8eef3);
        border-radius: 12px;
        padding: 32px;
        margin-bottom: 30px;
        text-align: center;
    }

    .token-display {
        background: #f8f9fa;
        border: 1px solid #dee2e6;
        border-radius: 8px;
        padding: 16px;
        margin: 20px 0;
        position: relative;
    }

    .token-display code {
        font-family: 'Courier New', monospace;
        font-size: 13px;
        word-break: break-all;
        color: #0066ff;
    }

    .copy-token-btn {
        position: absolute;
        top: 12px;
        right: 12px;
        padding: 6px 12px;
        background: #0066ff;
        color: white;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        font-size: 12px;
    }

    .copy-token-btn:hover {
        background: #0052cc;
    }

    .form-group {
        margin-bottom: 20px;
        text-align: left;
    }

    .form-label {
        display: block;
        margin-bottom: 8px;
        font-weight: 600;
        color: var(--text-primary, #1a1a1a);
    }

    .form-input, .form-select {
        width: 100%;
        padding: 12px 16px;
        border: 1px solid var(--border-color, #e8eef3);
        border-radius: 6px;
        font-size: 14px;
        transition: all 0.2s ease;
    }

    .form-input:focus, .form-select:focus {
        outline: none;
        border-color: #0066ff;
        box-shadow: 0 0 0 3px rgba(0, 102, 255, 0.1);
    }

    .btn-primary {
        padding: 12px 24px;
        background: #0066ff;
        border: none;
        border-radius: 6px;
        color: white;
        font-size: 14px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.2s ease;
    }

    .btn-primary:hover {
        background: #0052cc;
        transform: translateY(-2px);
        box-shadow: 0 6px 12px rgba(0, 102, 255, 0.3);
    }

    .btn-danger {
        padding: 12px 24px;
        background: #ff4444;
        border: none;
        border-radius: 6px;
        color: white;
        font-size: 14px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.2s ease;
    }

    .btn-danger:hover {
        background: #cc0000;
    }

    .empty-state {
        text-align: center;
        padding: 60px 20px;
        color: var(--text-secondary, #6c757d);
    }

    .empty-state i {
        font-size: 64px;
        margin-bottom: 20px;
        opacity: 0.3;
    }

    .tabs {
        display: flex;
        gap: 8px;
        margin-bottom: 24px;
        border-bottom: 2px solid var(--border-color, #e8eef3);
    }

    .tab {
        padding: 12px 24px;
        background: transparent;
        border: none;
        color: var(--text-secondary, #6c757d);
        font-size: 14px;
        font-weight: 600;
        cursor: pointer;
        border-bottom: 2px solid transparent;
        margin-bottom: -2px;
        transition: all 0.2s ease;
    }

    .tab:hover {
        color: #0066ff;
    }

    .tab.active {
        color: #0066ff;
        border-bottom-color: #0066ff;
    }

    .tab-content {
        display: none;
    }

    .tab-content.active {
        display: block;
    }
</style>
@endpush

@section('content')
<div class="content-wrapper">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="mb-0">API Token Management</h2>
            <p class="text-muted mb-0">Generate and manage your API access tokens</p>
        </div>
        <a href="{{ route('api-documentation.index') }}" class="btn btn-outline-primary">
            <i class="fa fa-book mr-2"></i> API Documentation
        </a>
    </div>

    <!-- Statistics -->
    <div class="stats-grid" id="token-stats">
        <div class="stat-card">
            <div class="stat-value" id="stat-total">0</div>
            <div class="stat-label">Total Tokens</div>
        </div>
        <div class="stat-card green">
            <div class="stat-value" id="stat-active">0</div>
            <div class="stat-label">Active Tokens</div>
        </div>
        <div class="stat-card orange">
            <div class="stat-value" id="stat-expired">0</div>
            <div class="stat-label">Expired Tokens</div>
        </div>
        <div class="stat-card red">
            <div class="stat-value" id="stat-never-used">0</div>
            <div class="stat-label">Never Used</div>
        </div>
    </div>

    <!-- Tabs -->
    <div class="tabs">
        <button class="tab active" onclick="switchTab('my-tokens')">My Tokens</button>
        @if(in_array('admin', user_roles()))
        <button class="tab" onclick="switchTab('generate-for-user')">Generate for User</button>
        @endif
    </div>

    <!-- My Tokens Tab -->
    <div class="tab-content active" id="my-tokens-tab">
        <!-- Generate New Token Section -->
        <div class="generate-section">
            <h3 class="mb-3"><i class="fa fa-key mr-2"></i> Generate New API Token</h3>
            <p class="text-muted mb-4">Create a new token to access the REST API</p>
            
            <form id="generate-token-form" class="row justify-content-center">
                <div class="col-md-8">
                    <div class="form-group">
                        <label class="form-label">Token Name</label>
                        <input type="text" name="token_name" class="form-input" placeholder="e.g., Mobile App Token" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Expires In (Days)</label>
                        <select name="expires_in_days" class="form-select" required>
                            <option value="7">7 Days</option>
                            <option value="30">30 Days</option>
                            <option value="90">90 Days</option>
                            <option value="180">180 Days</option>
                            <option value="365" selected>1 Year (365 Days)</option>
                        </select>
                    </div>
                    
                    <button type="submit" class="btn btn-primary">
                        <i class="fa fa-plus-circle mr-2"></i> Generate Token
                    </button>
                </div>
            </form>

            <!-- Token Display (Hidden by default) -->
            <div id="new-token-display" style="display: none;" class="mt-4">
                <div class="alert alert-warning">
                    <i class="fa fa-exclamation-triangle mr-2"></i>
                    <strong>Important:</strong> Copy this token now. You won't be able to see it again!
                </div>
                <div class="token-display">
                    <code id="generated-token"></code>
                    <button class="copy-token-btn" onclick="copyToken()">
                        <i class="fa fa-copy mr-1"></i> Copy
                    </button>
                </div>
            </div>
        </div>

        <!-- Existing Tokens -->
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h3 class="mb-0">Your API Tokens</h3>
            <button class="btn btn-danger" onclick="revokeAllTokens()">
                <i class="fa fa-trash mr-2"></i> Revoke All
            </button>
        </div>

        <div id="tokens-list">
            @if($userTokens->isEmpty())
            <div class="empty-state">
                <i class="fa fa-key"></i>
                <h4>No API Tokens Yet</h4>
                <p>Generate your first token to start using the API</p>
            </div>
            @else
                @foreach($userTokens as $token)
                <div class="token-card" data-token-id="{{ $token['id'] }}">
                    <div class="token-header">
                        <div class="token-name">{{ $token['name'] }}</div>
                        <span class="token-status {{ \Carbon\Carbon::parse($token['expires_at'])->isFuture() ? 'active' : 'expired' }}">
                            {{ \Carbon\Carbon::parse($token['expires_at'])->isFuture() ? 'Active' : 'Expired' }}
                        </span>
                    </div>
                    
                    <div class="token-info">
                        <div class="token-info-item">
                            <span class="token-info-label">Created</span>
                            <span class="token-info-value">{{ $token['created_at'] }}</span>
                        </div>
                        <div class="token-info-item">
                            <span class="token-info-label">Last Used</span>
                            <span class="token-info-value">{{ $token['last_used_at'] }}</span>
                        </div>
                        <div class="token-info-item">
                            <span class="token-info-label">Expires</span>
                            <span class="token-info-value">{{ $token['expires_at'] }}</span>
                        </div>
                    </div>
                    
                    <div class="token-actions">
                        <button class="btn-revoke" onclick="revokeToken('{{ $token['id'] }}')">
                            <i class="fa fa-trash mr-1"></i> Revoke
                        </button>
                    </div>
                </div>
                @endforeach
            @endif
        </div>
    </div>

    <!-- Generate for User Tab (Admin Only) -->
    @if(in_array('admin', user_roles()))
    <div class="tab-content" id="generate-for-user-tab">
        <div class="generate-section">
            <h3 class="mb-3"><i class="fa fa-users mr-2"></i> Generate Token for User</h3>
            <p class="text-muted mb-4">Create an API token for any user in the system</p>
            
            <form id="generate-user-token-form" class="row justify-content-center">
                <div class="col-md-8">
                    <div class="form-group">
                        <label class="form-label">Select User</label>
                        <select name="user_id" id="user-select" class="form-select" required>
                            <option value="">Loading users...</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Token Name</label>
                        <input type="text" name="token_name" class="form-input" placeholder="e.g., Admin API Token" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Expires In (Days)</label>
                        <select name="expires_in_days" class="form-select" required>
                            <option value="7">7 Days</option>
                            <option value="30">30 Days</option>
                            <option value="90">90 Days</option>
                            <option value="180">180 Days</option>
                            <option value="365" selected>1 Year (365 Days)</option>
                        </select>
                    </div>
                    
                    <button type="submit" class="btn btn-primary">
                        <i class="fa fa-plus-circle mr-2"></i> Generate Token for User
                    </button>
                </div>
            </form>

            <!-- Token Display for User (Hidden by default) -->
            <div id="new-user-token-display" style="display: none;" class="mt-4">
                <div class="alert alert-warning">
                    <i class="fa fa-exclamation-triangle mr-2"></i>
                    <strong>Important:</strong> Copy this token now and share it securely with the user. You won't be able to see it again!
                </div>
                <div class="token-display">
                    <code id="generated-user-token"></code>
                    <button class="copy-token-btn" onclick="copyUserToken()">
                        <i class="fa fa-copy mr-1"></i> Copy
                    </button>
                </div>
                <div class="mt-3">
                    <p><strong>Generated for:</strong> <span id="token-user-info"></span></p>
                </div>
            </div>
        </div>
    </div>
    @endif
</div>
@endsection

@push('scripts')
<script>
    const CSRF_TOKEN = '{{ csrf_token() }}';

    // Load statistics
    function loadStats() {
        $.ajax({
            url: '{{ route("api-tokens.stats") }}',
            method: 'GET',
            success: function(response) {
                if (response.status === 'success') {
                    $('#stat-total').text(response.data.total);
                    $('#stat-active').text(response.data.active);
                    $('#stat-expired').text(response.data.expired);
                    $('#stat-never-used').text(response.data.never_used);
                }
            }
        });
    }

    // Generate token
    $('#generate-token-form').on('submit', function(e) {
        e.preventDefault();
        
        const formData = {
            token_name: $(this).find('[name="token_name"]').val(),
            expires_in_days: $(this).find('[name="expires_in_days"]').val(),
            _token: CSRF_TOKEN
        };

        $.ajax({
            url: '{{ route("api-tokens.generate") }}',
            method: 'POST',
            data: formData,
            success: function(response) {
                if (response.status === 'success') {
                    $('#generated-token').text(response.data.token);
                    $('#new-token-display').slideDown();
                    
                    Swal.fire({
                        icon: 'success',
                        title: 'Token Generated!',
                        text: 'Your API token has been created successfully.',
                        confirmButtonText: 'OK'
                    }).then(() => {
                        setTimeout(() => {
                            location.reload();
                        }, 1000);
                    });
                }
            },
            error: function(xhr) {
                Swal.fire({
                    icon: 'error',
                    title: 'Error',
                    text: xhr.responseJSON?.message || 'Failed to generate token'
                });
            }
        });
    });

    // Copy token
    function copyToken() {
        const token = $('#generated-token').text();
        navigator.clipboard.writeText(token).then(() => {
            Swal.fire({
                icon: 'success',
                title: 'Copied!',
                text: 'Token copied to clipboard',
                timer: 2000,
                showConfirmButton: false
            });
        });
    }

    // Revoke token
    function revokeToken(tokenId) {
        Swal.fire({
            title: 'Revoke Token?',
            text: "This action cannot be undone. The token will be permanently deleted.",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#ff4444',
            cancelButtonColor: '#6c757d',
            confirmButtonText: 'Yes, revoke it!'
        }).then((result) => {
            if (result.isConfirmed) {
                $.ajax({
                    url: '{{ route("api-tokens.revoke", ":id") }}'.replace(':id', tokenId),
                    method: 'DELETE',
                    data: { _token: CSRF_TOKEN },
                    success: function(response) {
                        if (response.status === 'success') {
                            $(`[data-token-id="${tokenId}"]`).fadeOut(300, function() {
                                $(this).remove();
                                loadStats();
                            });
                            
                            Swal.fire({
                                icon: 'success',
                                title: 'Revoked!',
                                text: 'Token has been revoked successfully.',
                                timer: 2000,
                                showConfirmButton: false
                            });
                        }
                    }
                });
            }
        });
    }

    // Revoke all tokens
    function revokeAllTokens() {
        Swal.fire({
            title: 'Revoke All Tokens?',
            text: "This will revoke all your API tokens. You'll need to generate new ones.",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#ff4444',
            cancelButtonColor: '#6c757d',
            confirmButtonText: 'Yes, revoke all!',
            input: 'checkbox',
            inputValue: 1,
            inputPlaceholder: 'Keep current session token'
        }).then((result) => {
            if (result.isConfirmed) {
                $.ajax({
                    url: '{{ route("api-tokens.revoke-all") }}',
                    method: 'POST',
                    data: { 
                        _token: CSRF_TOKEN,
                        keep_current: result.value
                    },
                    success: function(response) {
                        Swal.fire({
                            icon: 'success',
                            title: 'Success!',
                            text: response.message,
                            confirmButtonText: 'OK'
                        }).then(() => {
                            location.reload();
                        });
                    }
                });
            }
        });
    }

    // Tab switching
    function switchTab(tabName) {
        $('.tab').removeClass('active');
        $('.tab-content').removeClass('active');
        
        $(`button:contains("${tabName === 'my-tokens' ? 'My Tokens' : 'Generate for User'}")`).addClass('active');
        $(`#${tabName}-tab`).addClass('active');
    }

    @if(in_array('admin', user_roles()))
    // Load users for admin
    function loadUsers() {
        $.ajax({
            url: '{{ route("api-tokens.get-users") }}',
            method: 'GET',
            success: function(response) {
                if (response.status === 'success') {
                    const select = $('#user-select');
                    select.empty();
                    select.append('<option value="">Select a user...</option>');
                    
                    response.data.forEach(user => {
                        select.append(`<option value="${user.id}">${user.name} (${user.email})</option>`);
                    });
                }
            }
        });
    }

    // Generate token for user
    $('#generate-user-token-form').on('submit', function(e) {
        e.preventDefault();
        
        const formData = {
            user_id: $(this).find('[name="user_id"]').val(),
            token_name: $(this).find('[name="token_name"]').val(),
            expires_in_days: $(this).find('[name="expires_in_days"]').val(),
            _token: CSRF_TOKEN
        };

        $.ajax({
            url: '{{ route("api-tokens.generate-for-user") }}',
            method: 'POST',
            data: formData,
            success: function(response) {
                if (response.status === 'success') {
                    $('#generated-user-token').text(response.data.token);
                    $('#token-user-info').text(`${response.data.user.name} (${response.data.user.email})`);
                    $('#new-user-token-display').slideDown();
                    
                    Swal.fire({
                        icon: 'success',
                        title: 'Token Generated!',
                        text: response.message,
                        confirmButtonText: 'OK'
                    });
                }
            },
            error: function(xhr) {
                Swal.fire({
                    icon: 'error',
                    title: 'Error',
                    text: xhr.responseJSON?.message || 'Failed to generate token'
                });
            }
        });
    });

    // Copy user token
    function copyUserToken() {
        const token = $('#generated-user-token').text();
        navigator.clipboard.writeText(token).then(() => {
            Swal.fire({
                icon: 'success',
                title: 'Copied!',
                text: 'Token copied to clipboard',
                timer: 2000,
                showConfirmButton: false
            });
        });
    }
    @endif

    // Initialize on page load
    $(document).ready(function() {
        loadStats();
        @if(in_array('admin', user_roles()))
        loadUsers();
        @endif
    });
</script>
@endpush
