@extends('layouts.app')

@push('styles')
<style>
    :root {
        --primary-color: #0066ff;
        --primary-dark: #0052cc;
        --success-color: #00c851;
        --danger-color: #ff4444;
        --warning-color: #ffbb33;
        --info-color: #33b5e5;
        --dark-bg: #1a1d2e;
        --darker-bg: #151824;
        --card-bg: #242736;
        --border-color: #2d3142;
        --text-primary: #ffffff;
        --text-secondary: #a0a3bd;
        --code-bg: #1e2139;
    }

    body {
        background: var(--darker-bg);
        color: var(--text-primary);
        font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
    }

    .api-docs-container {
        display: flex;
        min-height: 100vh;
        background: var(--darker-bg);
    }

    /* Sidebar Styles */
    .api-sidebar {
        width: 280px;
        background: var(--dark-bg);
        border-right: 1px solid var(--border-color);
        position: fixed;
        height: 100vh;
        overflow-y: auto;
        z-index: 1000;
        transition: all 0.3s ease;
    }

    .api-sidebar::-webkit-scrollbar {
        width: 6px;
    }

    .api-sidebar::-webkit-scrollbar-track {
        background: var(--dark-bg);
    }

    .api-sidebar::-webkit-scrollbar-thumb {
        background: var(--border-color);
        border-radius: 3px;
    }

    .sidebar-header {
        padding: 24px 20px;
        border-bottom: 1px solid var(--border-color);
        position: sticky;
        top: 0;
        background: var(--dark-bg);
        z-index: 10;
    }

    .sidebar-header h2 {
        font-size: 20px;
        font-weight: 700;
        margin: 0;
        color: var(--text-primary);
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .sidebar-header h2 i {
        color: var(--primary-color);
    }

    .sidebar-nav {
        padding: 16px 0;
    }

    .nav-section {
        margin-bottom: 8px;
    }

    .nav-section-title {
        padding: 12px 20px 8px;
        font-size: 11px;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        color: var(--text-secondary);
    }

    .nav-link {
        display: flex;
        align-items: center;
        padding: 10px 20px;
        color: var(--text-secondary);
        text-decoration: none;
        transition: all 0.2s ease;
        font-size: 14px;
        border-left: 3px solid transparent;
    }

    .nav-link:hover {
        background: rgba(0, 102, 255, 0.1);
        color: var(--primary-color);
        border-left-color: var(--primary-color);
    }

    .nav-link.active {
        background: rgba(0, 102, 255, 0.15);
        color: var(--primary-color);
        border-left-color: var(--primary-color);
        font-weight: 600;
    }

    .nav-link i {
        margin-right: 12px;
        width: 18px;
        text-align: center;
        font-size: 16px;
    }

    .endpoint-count {
        margin-left: auto;
        background: var(--card-bg);
        padding: 2px 8px;
        border-radius: 10px;
        font-size: 11px;
        font-weight: 600;
    }

    /* Main Content Styles */
    .api-content {
        flex: 1;
        margin-left: 280px;
        padding: 40px;
        max-width: 1400px;
    }

    .content-header {
        margin-bottom: 40px;
    }

    .content-header h1 {
        font-size: 36px;
        font-weight: 800;
        margin: 0 0 12px 0;
        background: linear-gradient(135deg, var(--primary-color), var(--info-color));
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
    }

    .content-header p {
        font-size: 16px;
        color: var(--text-secondary);
        margin: 0;
        line-height: 1.6;
    }

    /* API Info Cards */
    .api-info-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
        gap: 20px;
        margin-bottom: 40px;
    }

    .info-card {
        background: var(--card-bg);
        border: 1px solid var(--border-color);
        border-radius: 12px;
        padding: 24px;
        transition: all 0.3s ease;
    }

    .info-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 12px 24px rgba(0, 0, 0, 0.3);
        border-color: var(--primary-color);
    }

    .info-card-icon {
        width: 48px;
        height: 48px;
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 24px;
        margin-bottom: 16px;
    }

    .info-card-icon.primary {
        background: rgba(0, 102, 255, 0.15);
        color: var(--primary-color);
    }

    .info-card-icon.success {
        background: rgba(0, 200, 81, 0.15);
        color: var(--success-color);
    }

    .info-card-icon.warning {
        background: rgba(255, 187, 51, 0.15);
        color: var(--warning-color);
    }

    .info-card h3 {
        font-size: 14px;
        font-weight: 600;
        color: var(--text-secondary);
        margin: 0 0 8px 0;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .info-card-value {
        font-size: 28px;
        font-weight: 700;
        color: var(--text-primary);
        margin: 0;
        font-family: 'JetBrains Mono', monospace;
    }

    .info-card-url {
        font-size: 13px;
        color: var(--text-secondary);
        word-break: break-all;
        font-family: 'JetBrains Mono', monospace;
        background: var(--code-bg);
        padding: 8px 12px;
        border-radius: 6px;
        margin-top: 8px;
    }

    /* Endpoint Section */
    .endpoint-section {
        margin-bottom: 48px;
    }

    .section-title {
        font-size: 28px;
        font-weight: 700;
        margin: 0 0 24px 0;
        color: var(--text-primary);
        display: flex;
        align-items: center;
        gap: 12px;
        padding-bottom: 16px;
        border-bottom: 2px solid var(--border-color);
    }

    .section-title i {
        color: var(--primary-color);
    }

    /* Endpoint Card */
    .endpoint-card {
        background: var(--card-bg);
        border: 1px solid var(--border-color);
        border-radius: 12px;
        margin-bottom: 20px;
        overflow: hidden;
        transition: all 0.3s ease;
    }

    .endpoint-card:hover {
        border-color: var(--primary-color);
        box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
    }

    .endpoint-header {
        padding: 20px 24px;
        cursor: pointer;
        display: flex;
        align-items: center;
        gap: 16px;
        transition: background 0.2s ease;
    }

    .endpoint-header:hover {
        background: rgba(0, 102, 255, 0.05);
    }

    .http-method {
        padding: 6px 12px;
        border-radius: 6px;
        font-size: 12px;
        font-weight: 700;
        font-family: 'JetBrains Mono', monospace;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        min-width: 70px;
        text-align: center;
    }

    .http-method.get {
        background: rgba(0, 200, 81, 0.15);
        color: var(--success-color);
    }

    .http-method.post {
        background: rgba(0, 102, 255, 0.15);
        color: var(--primary-color);
    }

    .http-method.put,
    .http-method.patch {
        background: rgba(255, 187, 51, 0.15);
        color: var(--warning-color);
    }

    .http-method.delete {
        background: rgba(255, 68, 68, 0.15);
        color: var(--danger-color);
    }

    .endpoint-path {
        flex: 1;
        font-family: 'JetBrains Mono', monospace;
        font-size: 14px;
        color: var(--text-primary);
        font-weight: 500;
    }

    .endpoint-description {
        color: var(--text-secondary);
        font-size: 13px;
    }

    .auth-badge {
        padding: 4px 10px;
        border-radius: 12px;
        font-size: 11px;
        font-weight: 600;
        background: rgba(255, 187, 51, 0.15);
        color: var(--warning-color);
        display: inline-flex;
        align-items: center;
        gap: 4px;
    }

    .expand-icon {
        margin-left: auto;
        transition: transform 0.3s ease;
        color: var(--text-secondary);
    }

    .endpoint-card.expanded .expand-icon {
        transform: rotate(180deg);
    }

    .endpoint-body {
        padding: 0 24px 24px;
        display: none;
        border-top: 1px solid var(--border-color);
        padding-top: 24px;
    }

    .endpoint-card.expanded .endpoint-body {
        display: block;
    }

    /* Tabs */
    .endpoint-tabs {
        display: flex;
        gap: 8px;
        margin-bottom: 20px;
        border-bottom: 1px solid var(--border-color);
    }

    .endpoint-tab {
        padding: 10px 20px;
        background: transparent;
        border: none;
        color: var(--text-secondary);
        font-size: 14px;
        font-weight: 600;
        cursor: pointer;
        border-bottom: 2px solid transparent;
        transition: all 0.2s ease;
    }

    .endpoint-tab:hover {
        color: var(--primary-color);
    }

    .endpoint-tab.active {
        color: var(--primary-color);
        border-bottom-color: var(--primary-color);
    }

    .tab-content {
        display: none;
    }

    .tab-content.active {
        display: block;
    }

    /* Code Block */
    .code-block {
        background: var(--code-bg);
        border: 1px solid var(--border-color);
        border-radius: 8px;
        padding: 20px;
        margin: 16px 0;
        position: relative;
        overflow-x: auto;
    }

    .code-block pre {
        margin: 0;
        font-family: 'JetBrains Mono', monospace;
        font-size: 13px;
        line-height: 1.6;
        color: var(--text-primary);
    }

    .code-block-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 12px;
        padding-bottom: 12px;
        border-bottom: 1px solid var(--border-color);
    }

    .code-language {
        font-size: 11px;
        font-weight: 700;
        text-transform: uppercase;
        color: var(--text-secondary);
        letter-spacing: 0.5px;
    }

    .copy-btn {
        padding: 6px 12px;
        background: rgba(0, 102, 255, 0.15);
        border: 1px solid var(--primary-color);
        border-radius: 6px;
        color: var(--primary-color);
        font-size: 12px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.2s ease;
        display: flex;
        align-items: center;
        gap: 6px;
    }

    .copy-btn:hover {
        background: var(--primary-color);
        color: white;
    }

    /* Try It Out Section */
    .try-it-section {
        background: var(--dark-bg);
        border: 1px solid var(--border-color);
        border-radius: 8px;
        padding: 24px;
        margin-top: 20px;
    }

    .try-it-header {
        display: flex;
        align-items: center;
        gap: 12px;
        margin-bottom: 20px;
    }

    .try-it-header h4 {
        margin: 0;
        font-size: 16px;
        font-weight: 700;
        color: var(--text-primary);
    }

    .try-it-header i {
        color: var(--primary-color);
    }

    .form-group {
        margin-bottom: 16px;
    }

    .form-label {
        display: block;
        margin-bottom: 8px;
        font-size: 13px;
        font-weight: 600;
        color: var(--text-secondary);
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .form-input,
    .form-textarea {
        width: 100%;
        padding: 12px 16px;
        background: var(--code-bg);
        border: 1px solid var(--border-color);
        border-radius: 6px;
        color: var(--text-primary);
        font-family: 'JetBrains Mono', monospace;
        font-size: 13px;
        transition: all 0.2s ease;
    }

    .form-input:focus,
    .form-textarea:focus {
        outline: none;
        border-color: var(--primary-color);
        box-shadow: 0 0 0 3px rgba(0, 102, 255, 0.1);
    }

    .form-textarea {
        min-height: 120px;
        resize: vertical;
    }

    .btn-primary {
        padding: 12px 24px;
        background: var(--primary-color);
        border: none;
        border-radius: 6px;
        color: white;
        font-size: 14px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.2s ease;
        display: inline-flex;
        align-items: center;
        gap: 8px;
    }

    .btn-primary:hover {
        background: var(--primary-dark);
        transform: translateY(-2px);
        box-shadow: 0 6px 12px rgba(0, 102, 255, 0.3);
    }

    .response-section {
        margin-top: 20px;
        padding-top: 20px;
        border-top: 1px solid var(--border-color);
    }

    .response-status {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        padding: 8px 16px;
        border-radius: 6px;
        font-size: 13px;
        font-weight: 700;
        margin-bottom: 16px;
    }

    .response-status.success {
        background: rgba(0, 200, 81, 0.15);
        color: var(--success-color);
    }

    .response-status.error {
        background: rgba(255, 68, 68, 0.15);
        color: var(--danger-color);
    }

    /* Parameters Table */
    .params-table {
        width: 100%;
        border-collapse: collapse;
        margin: 16px 0;
    }

    .params-table th,
    .params-table td {
        padding: 12px;
        text-align: left;
        border-bottom: 1px solid var(--border-color);
    }

    .params-table th {
        font-size: 12px;
        font-weight: 700;
        text-transform: uppercase;
        color: var(--text-secondary);
        letter-spacing: 0.5px;
    }

    .params-table td {
        font-size: 13px;
        color: var(--text-primary);
    }

    .param-name {
        font-family: 'JetBrains Mono', monospace;
        color: var(--primary-color);
        font-weight: 600;
    }

    .param-type {
        font-family: 'JetBrains Mono', monospace;
        font-size: 12px;
        padding: 2px 8px;
        background: var(--code-bg);
        border-radius: 4px;
        color: var(--warning-color);
    }

    .param-required {
        color: var(--danger-color);
        font-size: 11px;
        font-weight: 700;
    }

    /* Responsive */
    @media (max-width: 768px) {
        .api-sidebar {
            transform: translateX(-100%);
        }

        .api-sidebar.mobile-open {
            transform: translateX(0);
        }

        .api-content {
            margin-left: 0;
            padding: 20px;
        }

        .api-info-grid {
            grid-template-columns: 1fr;
        }
    }

    /* Animations */
    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(10px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .endpoint-card {
        animation: fadeIn 0.3s ease;
    }

    /* Syntax Highlighting */
    .json-key {
        color: #89ddff;
    }

    .json-string {
        color: #c3e88d;
    }

    .json-number {
        color: #f78c6c;
    }

    .json-boolean {
        color: #c792ea;
    }

    .json-null {
        color: #ff5370;
    }

    .lang-tab {
        padding: 4px 12px;
        border-radius: 4px;
        background: transparent;
        border: 1px solid var(--border-color);
        color: var(--text-secondary);
        cursor: pointer;
        font-size: 12px;
        transition: all 0.2s;
    }
    
    .lang-tab:hover {
        border-color: var(--primary-color);
        color: var(--primary-color);
    }
    
    .lang-tab.active {
        background: rgba(0, 102, 255, 0.1);
        border-color: var(--primary-color);
        color: var(--primary-color);
        font-weight: 600;
    }
    /* Mobile Responsiveness */
    .mobile-menu-toggle {
        display: none;
        position: fixed;
        bottom: 24px;
        right: 24px;
        z-index: 1002;
        width: 56px;
        height: 56px;
        border-radius: 50%;
        background: var(--primary-color);
        color: white;
        border: none;
        box-shadow: 0 4px 12px rgba(0, 102, 255, 0.4);
        cursor: pointer;
        align-items: center;
        justify-content: center;
        font-size: 24px;
        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    }
    
    .mobile-menu-toggle:active {
        transform: scale(0.95);
    }

    .sidebar-overlay {
        display: none;
        position: fixed;
        inset: 0;
        background: rgba(0, 0, 0, 0.6);
        z-index: 999;
        backdrop-filter: blur(4px);
        opacity: 0;
        transition: opacity 0.3s;
    }
    
    .sidebar-overlay.active {
        display: block;
        opacity: 1;
    }

    @media (max-width: 992px) {
        .mobile-menu-toggle {
            display: flex;
        }

        .api-sidebar {
            transform: translateX(-100%);
            width: 85%;
            max-width: 320px;
            box-shadow: 4px 0 24px rgba(0,0,0,0.5);
            background: var(--dark-bg);
        }

        .api-sidebar.active {
            transform: translateX(0);
        }

        .api-content {
            margin-left: 0;
            padding: 24px 16px;
            padding-bottom: 90px;
            width: 100%;
        }

        .content-header {
            flex-direction: column;
            gap: 16px;
        }
        
        .content-header > div {
            flex-direction: column;
            align-items: flex-start !important;
            gap: 16px;
        }
        
        .content-header h1 {
            font-size: 28px;
        }
        
        .api-info-grid {
            grid-template-columns: 1fr;
        }
        
        .endpoint-header {
            flex-direction: column;
            align-items: flex-start;
            gap: 12px;
        }
        
        .endpoint-method {
            width: 100%;
            justify-content: center;
        }
    }
</style>
@endpush

@section('content')
<div class="api-docs-container">
    <div class="sidebar-overlay" onclick="toggleSidebar()"></div>
    <button class="mobile-menu-toggle" onclick="toggleSidebar()">
        <i class="fa fa-bars"></i>
    </button>
    <!-- Sidebar -->
    <aside class="api-sidebar">
        <div class="sidebar-header">
            <h2><i class="fa fa-code"></i> API Docs</h2>
        </div>
        <nav class="sidebar-nav">
            @foreach($groupedRoutes as $category => $routes)
            <div class="nav-section">
                <div class="nav-section-title">{{ $category }}</div>
                <a href="#{{ Str::slug($category) }}" class="nav-link">
                    <i class="fa fa-{{ $categoryIcons[$category] ?? 'circle' }}"></i>
                    <span>{{ $category }}</span>
                    <span class="endpoint-count">{{ count($routes) }}</span>
                </a>
            </div>
            @endforeach
        </nav>
    </aside>

    <!-- Main Content -->
    <main class="api-content">
        <div class="content-header">
            <div style="display: flex; justify-content: space-between; align-items: center;">
                <div>
                    <h1>API Documentation</h1>
                    <p>Complete reference for the WorkSuite REST API. Authenticate, manage resources, and integrate with your applications.</p>
                </div>
                <a href="{{ route('api-tokens.index') }}" class="btn btn-primary" style="padding: 12px 24px; background: #0066ff; color: white; text-decoration: none; border-radius: 6px; font-weight: 600; display: inline-flex; align-items: center; gap: 8px; white-space: nowrap;">
                    <i class="fa fa-key"></i> Manage API Tokens
                </a>
            </div>
        </div>

        <!-- API Info Cards -->
        <div class="api-info-grid">
            <div class="info-card">
                <div class="info-card-icon primary">
                    <i class="fa fa-link"></i>
                </div>
                <h3>Base URL</h3>
                <div class="info-card-url">{{ $apiBaseUrl }}</div>
            </div>
            <div class="info-card">
                <div class="info-card-icon success">
                    <i class="fa fa-check-circle"></i>
                </div>
                <h3>Total Endpoints</h3>
                <p class="info-card-value">{{ array_sum(array_map('count', $groupedRoutes)) }}</p>
            </div>
            <div class="info-card">
                <div class="info-card-icon warning">
                    <i class="fa fa-shield-alt"></i>
                </div>
                <h3>Authentication</h3>
                <p class="info-card-value">Bearer Token</p>
            </div>
        </div>

        <!-- Endpoints by Category -->
        @foreach($groupedRoutes as $category => $routes)
        <section class="endpoint-section" id="{{ Str::slug($category) }}">
            <h2 class="section-title">
                <i class="fa fa-{{ $categoryIcons[$category] ?? 'circle' }}"></i>
                {{ $category }}
            </h2>

            @foreach($routes as $route)
            <div class="endpoint-card" data-endpoint-id="{{ $route['uniqueId'] }}">
                <div class="endpoint-header" onclick="toggleEndpoint(this)">
                    @foreach($route['methods'] as $method)
                    <span class="http-method {{ strtolower($method) }}">{{ $method }}</span>
                    @endforeach
                    <div class="endpoint-path">{{ $route['uri'] }}</div>
                    @if($route['requiresAuth'])
                    <span class="auth-badge">
                        <i class="fa fa-lock"></i> Auth Required
                    </span>
                    @endif
                    <i class="fa fa-chevron-down expand-icon"></i>
                </div>
                <div class="endpoint-description" style="padding: 0 24px 16px;">
                    {{ $route['description'] }}
                </div>

                <div class="endpoint-body">
                    <!-- Tabs -->
                    <div class="endpoint-tabs">
                        <button class="endpoint-tab active" onclick="switchTab(this, 'overview')">Overview</button>
                        @if(!empty($route['parameters']))
                        <button class="endpoint-tab" onclick="switchTab(this, 'parameters')">Parameters</button>
                        @endif
                        <button class="endpoint-tab" onclick="switchTab(this, 'request')">Code Examples</button>
                        <button class="endpoint-tab" onclick="switchTab(this, 'response')">Response</button>
                        <button class="endpoint-tab" onclick="switchTab(this, 'try')">Try It</button>
                    </div>

                    <!-- Overview Tab -->
                    <div class="tab-content active" data-tab="overview">
                        <h4 style="color: var(--text-primary); margin-bottom: 12px;">Endpoint Details</h4>
                        <table class="params-table">
                            <tr>
                                <td><strong>Controller:</strong></td>
                                <td><code>{{ $route['controller'] }}</code></td>
                            </tr>
                            <tr>
                                <td><strong>Method:</strong></td>
                                <td><code>{{ $route['method'] }}</code></td>
                            </tr>
                            <tr>
                                <td><strong>Route Name:</strong></td>
                                <td><code>{{ $route['name'] ?? 'N/A' }}</code></td>
                            </tr>
                            <tr>
                                <td><strong>Authentication:</strong></td>
                                <td>{{ $route['requiresAuth'] ? 'Required' : 'Not Required' }}</td>
                            </tr>
                        </table>
                    </div>

                    <!-- Parameters Tab -->
                    @if(!empty($route['parameters']))
                    <div class="tab-content" data-tab="parameters">
                        <h4 style="color: var(--text-primary); margin-bottom: 12px;">URL Parameters</h4>
                        <table class="params-table">
                            <thead>
                                <tr>
                                    <th>Name</th>
                                    <th>Type</th>
                                    <th>Required</th>
                                    <th>Description</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach($route['parameters'] as $param)
                                <tr>
                                    <td><span class="param-name">{{ $param['name'] }}</span></td>
                                    <td><span class="param-type">{{ $param['type'] }}</span></td>
                                    <td>
                                        @if($param['required'])
                                        <span class="param-required">REQUIRED</span>
                                        @else
                                        <span style="color: var(--text-secondary);">Optional</span>
                                        @endif
                                    </td>
                                    <td>{{ $param['description'] }}</td>
                                </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                    @endif

                    <!-- Code Examples Tab -->
                    <div class="tab-content" data-tab="request">
                        <div class="code-examples-header" style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px;">
                            <h4 style="color: var(--text-primary); margin: 0;">Code Examples</h4>
                            <div class="language-tabs" style="display: flex; gap: 8px;">
                                <button class="lang-tab active" onclick="switchLanguage(this, 'curl', '{{ $route['uniqueId'] }}')">cURL</button>
                                <button class="lang-tab" onclick="switchLanguage(this, 'javascript', '{{ $route['uniqueId'] }}')">JavaScript</button>
                                <button class="lang-tab" onclick="switchLanguage(this, 'php', '{{ $route['uniqueId'] }}')">PHP</button>
                                <button class="lang-tab" onclick="switchLanguage(this, 'python', '{{ $route['uniqueId'] }}')">Python</button>
                            </div>
                        </div>

                        <!-- cURL Snippet -->
                        <div class="code-block language-content" id="curl-{{ $route['uniqueId'] }}">
                            <div class="code-block-header">
                                <span class="code-language">Bash</span>
                                <button class="copy-btn" onclick="copyCode(this)">
                                    <i class="fa fa-copy"></i> Copy
                                </button>
                            </div>
                            <pre><code>{{ $route['codeSnippets']['curl'] }}</code></pre>
                        </div>

                        <!-- JavaScript Snippet -->
                        <div class="code-block language-content" id="javascript-{{ $route['uniqueId'] }}" style="display: none;">
                            <div class="code-block-header">
                                <span class="code-language">JavaScript</span>
                                <button class="copy-btn" onclick="copyCode(this)">
                                    <i class="fa fa-copy"></i> Copy
                                </button>
                            </div>
                            <pre><code>{{ $route['codeSnippets']['javascript'] }}</code></pre>
                        </div>

                        <!-- PHP Snippet -->
                        <div class="code-block language-content" id="php-{{ $route['uniqueId'] }}" style="display: none;">
                            <div class="code-block-header">
                                <span class="code-language">PHP</span>
                                <button class="copy-btn" onclick="copyCode(this)">
                                    <i class="fa fa-copy"></i> Copy
                                </button>
                            </div>
                            <pre><code>{{ $route['codeSnippets']['php'] }}</code></pre>
                        </div>

                        <!-- Python Snippet -->
                        <div class="code-block language-content" id="python-{{ $route['uniqueId'] }}" style="display: none;">
                            <div class="code-block-header">
                                <span class="code-language">Python</span>
                                <button class="copy-btn" onclick="copyCode(this)">
                                    <i class="fa fa-copy"></i> Copy
                                </button>
                            </div>
                            <pre><code>{{ $route['codeSnippets']['python'] }}</code></pre>
                        </div>
                        
                        @if($route['requestBody'])
                        <div style="margin-top: 24px;">
                            <h4 style="color: var(--text-primary); margin-bottom: 12px;">Request Body Schema</h4>
                            <div class="code-block">
                                <div class="code-block-header">
                                    <span class="code-language">JSON</span>
                                    <button class="copy-btn" onclick="copyCode(this)">
                                        <i class="fa fa-copy"></i> Copy
                                    </button>
                                </div>
                                <pre><code>{{ json_encode($route['requestBody'], JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES) }}</code></pre>
                            </div>
                        </div>
                        @endif
                    </div>

                    <!-- Response Tab -->
                    <div class="tab-content" data-tab="response">
                        <h4 style="color: var(--text-primary); margin-bottom: 12px;">Response Example</h4>
                        <div class="code-block">
                            <div class="code-block-header">
                                <span class="code-language">JSON</span>
                                <button class="copy-btn" onclick="copyCode(this)">
                                    <i class="fa fa-copy"></i> Copy
                                </button>
                            </div>
                            <pre><code>{{ json_encode($route['responseExample'], JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES) }}</code></pre>
                        </div>
                    </div>

                    <!-- Try It Tab -->
                    <div class="tab-content" data-tab="try">
                        <div class="try-it-section">
                            <div class="try-it-header">
                                <i class="fa fa-play-circle"></i>
                                <h4>Test This Endpoint</h4>
                            </div>

                            @if($route['requiresAuth'])
                            <div class="form-group">
                                <label class="form-label">Authorization Token</label>
                                <input type="text" class="form-input" placeholder="Bearer your-token-here" id="auth-token-{{ $route['uniqueId'] }}">
                            </div>
                            @endif

                            @if($route['requestBody'])
                            <div class="form-group">
                                <label class="form-label">Request Body (JSON)</label>
                                <textarea class="form-textarea" id="request-body-{{ $route['uniqueId'] }}">{{ json_encode($route['requestBody'], JSON_PRETTY_PRINT) }}</textarea>
                            </div>
                            @endif

                            <button class="btn-primary" 
                                data-uri="{{ $route['uri'] }}" 
                                data-method="{{ $route['methods'][0] }}" 
                                data-id="{{ $route['uniqueId'] }}" 
                                data-requires-auth="{{ $route['requiresAuth'] ? 'true' : 'false' }}"
                                onclick="testEndpoint(this)">
                                <i class="fa fa-paper-plane"></i> Send Request
                            </button>

                            <div class="response-section" id="response-{{ $route['uniqueId'] }}" style="display: none;">
                                <h4 style="color: var(--text-primary); margin-bottom: 12px;">Response</h4>
                                <div id="response-status-{{ $route['uniqueId'] }}"></div>
                                <div class="code-block">
                                    <pre><code id="response-body-{{ $route['uniqueId'] }}"></code></pre>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            @endforeach
        </section>
        @endforeach
    </main>
</div>

@endsection

@push('scripts')
<script>
    function toggleEndpoint(header) {
        const card = header.closest('.endpoint-card');
        card.classList.toggle('expanded');
    }

    function switchTab(button, tabName) {
        const card = button.closest('.endpoint-card');
        
        // Remove active class from all tabs and contents
        card.querySelectorAll('.endpoint-tab').forEach(tab => tab.classList.remove('active'));
        card.querySelectorAll('.tab-content').forEach(content => content.classList.remove('active'));
        
        // Add active class to clicked tab and corresponding content
        button.classList.add('active');
        card.querySelector(`[data-tab="${tabName}"]`).classList.add('active');
    }

    function copyCode(button) {
        const codeBlock = button.closest('.code-block').querySelector('code');
        const text = codeBlock.textContent;
        
        navigator.clipboard.writeText(text).then(() => {
            const originalText = button.innerHTML;
            button.innerHTML = '<i class="fa fa-check"></i> Copied!';
            setTimeout(() => {
                button.innerHTML = originalText;
            }, 2000);
        });
    }

    function testEndpoint(button) {
        // Get data from button attributes
        const uri = button.dataset.uri;
        const method = button.dataset.method;
        const id = button.dataset.id;
        const requiresAuth = button.dataset.requiresAuth === 'true';
        
        const responseSection = document.getElementById(`response-${id}`);
        const responseStatus = document.getElementById(`response-status-${id}`);
        const responseBody = document.getElementById(`response-body-${id}`);
        
        let headers = {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'X-Requested-With': 'XMLHttpRequest'
        };
        
        if (requiresAuth) {
            const token = document.getElementById(`auth-token-${id}`).value;
            if (token) {
                headers['Authorization'] = token.startsWith('Bearer ') ? token : `Bearer ${token}`;
            }
        }
        
        let body = null;
        const bodyInput = document.getElementById(`request-body-${id}`);
        if (bodyInput) {
            try {
                body = JSON.parse(bodyInput.value);
            } catch (e) {
                alert('Invalid JSON in request body');
                return;
            }
        }
        
        const url = '{{ config("app.url") }}/' + uri;
        
        fetch(url, {
            method: method,
            headers: headers,
            body: body ? JSON.stringify(body) : null
        })
        .then(response => {
            responseSection.style.display = 'block';
            
            const statusClass = response.ok ? 'success' : 'error';
            responseStatus.innerHTML = `
                <div class="response-status ${statusClass}">
                    <i class="fa fa-${response.ok ? 'check-circle' : 'times-circle'}"></i>
                    ${response.status} ${response.statusText}
                </div>
            `;
            
            return response.json();
        })
        .then(data => {
            responseBody.textContent = JSON.stringify(data, null, 2);
        })
        .catch(error => {
            responseSection.style.display = 'block';
            responseStatus.innerHTML = `
                <div class="response-status error">
                    <i class="fa fa-times-circle"></i>
                    Error
                </div>
            `;
            responseBody.textContent = error.message;
        });
    }

    // Smooth scroll for navigation
    document.querySelectorAll('.nav-link').forEach(link => {
        link.addEventListener('click', (e) => {
            e.preventDefault();
            const target = document.querySelector(link.getAttribute('href'));
            if (target) {
                target.scrollIntoView({ behavior: 'smooth', block: 'start' });
                
                // Update active state
                document.querySelectorAll('.nav-link').forEach(l => l.classList.remove('active'));
                link.classList.add('active');
            }
        });
    });

    function switchLanguage(button, lang, id) {
        // Find the container for this specific endpoint's code examples
        const tabContent = button.closest('.tab-content');
        
        // Remove active class from all language tabs in this section
        tabContent.querySelectorAll('.lang-tab').forEach(tab => {
            tab.classList.remove('active');
        });

        // Add active class to clicked tab
        button.classList.add('active');

        // Hide all code snippets
        tabContent.querySelectorAll('.language-content').forEach(content => {
            content.style.display = 'none';
        });

        // Show selected code snippet
        const selectedContent = document.getElementById(`${lang}-${id}`);
        if(selectedContent) {
            selectedContent.style.display = 'block';
        }
    }
    function toggleSidebar() {
        const sidebar = document.querySelector('.api-sidebar');
        const overlay = document.querySelector('.sidebar-overlay');
        
        if (sidebar && overlay) {
            sidebar.classList.toggle('active');
            overlay.classList.toggle('active');
            
            if (sidebar.classList.contains('active')) {
                document.body.style.overflow = 'hidden';
            } else {
                document.body.style.overflow = '';
            }
        }
    }

    // Auto-close on link click (Mobile)
    document.querySelectorAll('.nav-link').forEach(link => {
        link.addEventListener('click', () => {
            if (window.innerWidth <= 992) {
                const sidebar = document.querySelector('.api-sidebar');
                if (sidebar && sidebar.classList.contains('active')) {
                    toggleSidebar();
                }
            }
        });
    });
</script>
@endpush
