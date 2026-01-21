<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<style>
    /* Global Typography */
    body {
        font-family: 'Inter', sans-serif !important;
    }

    h1, h2, h3, h4, h5, h6 {
        font-family: 'Inter', sans-serif !important;
        font-weight: 700;
        letter-spacing: -0.02em;
    }

    .modern-layout {
        padding: 1.5rem;
    }

    /* Modern Card */
    .modern-card {
        background: white;
        border-radius: 16px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.05);
        padding: 24px;
        border: 1px solid #f1f5f9;
        margin-bottom: 24px;
        transition: transform 0.2s ease, box-shadow 0.2s ease;
    }

    /* Modern Page Title */
    .modern-page-title {
        font-size: 1.75rem;
        font-weight: 800;
        color: #1e293b;
        margin-bottom: 0.25rem;
        letter-spacing: -0.03em;
        position: relative;
        display: inline-block;
    }
    
    .modern-page-title::after {
        content: '';
        display: block;
        width: 40px;
        height: 4px;
        background: var(--header_color);
        border-radius: 2px;
        margin-top: 8px;
    }

    .modern-page-subtitle {
        font-size: 0.95rem;
        color: #64748b;
        margin-bottom: 2rem;
        font-weight: 500;
    }
    
    /* Modern Tables */
    .table-responsive {
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 2px 10px rgba(0,0,0,0.03);
    }

    table.dataTable {
        border-collapse: separate !important;
        border-spacing: 0;
        width: 100% !important;
        border: none !important;
    }

    table.dataTable thead th {
        background-color: #f8fafc !important;
        color: #475569 !important;
        font-weight: 600 !important;
        text-transform: uppercase;
        font-size: 0.75rem;
        letter-spacing: 0.05em;
        border-bottom: 2px solid #e2e8f0 !important;
        padding: 16px !important;
        vertical-align: middle;
    }
    
    /* Use brand color for sorting icons if possible, or border */
    table.dataTable thead th.sorting_asc,
    table.dataTable thead th.sorting_desc {
        color: var(--header_color) !important;
        border-bottom-color: var(--header_color) !important;
    }

    table.dataTable tbody td {
        padding: 16px !important;
        vertical-align: middle;
        border-bottom: 1px solid #f1f5f9 !important;
        color: #334155;
        font-size: 0.9rem;
    }

    table.dataTable tbody tr:last-child td {
        border-bottom: none !important;
    }

    table.dataTable tbody tr:hover td {
        background-color: color-mix(in srgb, var(--header_color), white 97%) !important; 
    }

    /* Modal Styling */
    .modal-content {
        border-radius: 20px !important;
        border: none !important;
        box-shadow: 0 20px 50px rgba(0,0,0,0.1) !important;
        overflow: hidden;
    }

    .modal-header {
        background-color: #ffffff;
        border-bottom: 1px solid #f1f5f9;
        padding: 20px 24px;
    }

    .modal-title {
        font-weight: 700;
        color: #1e293b;
    }
    
    .modal-body {
        padding: 24px;
    }

    .modal-footer {
        background-color: #f8fafc;
        border-top: 1px solid #f1f5f9;
        padding: 16px 24px;
    }
    
    /* Buttons utilizing brand color */
    .btn-primary {
        border-radius: 8px;
        padding: 10px 20px;
        font-weight: 600;
        letter-spacing: 0.01em;
        box-shadow: 0 4px 6px -1px color-mix(in srgb, var(--header_color), transparent 50%);
    }
    
    .btn-primary:hover {
        transform: translateY(-1px);
        box-shadow: 0 6px 8px -1px color-mix(in srgb, var(--header_color), transparent 40%);
    }

    /* Filter Box */
    .filter-box {
        border-radius: 12px !important;
        box-shadow: 0 2px 4px rgba(0,0,0,0.02) !important;
        border: 1px solid #f1f5f9 !important;
        background: white;
    }

    /* Sidebar Brand Color & Balance */
    .sidebar-dark .main-sidebar,
    .sidebar-dark .sidebar-brand-box,
    .sidebar-dark .sidebar-menu,
    .sidebar-dark .sidebarTogglerBox {
        background-color: var(--header_color) !important;
        background-image: linear-gradient(to bottom, rgba(255,255,255,0.05), rgba(0,0,0,0.05)) !important;
        border-right: 1px solid rgba(255,255,255,0.1);
    }
    
    /* Ensure logo area blends */
    .sidebar-dark .sidebar-brand-box {
        border-bottom: 1px solid rgba(255,255,255,0.1);
    }

    /* Nav Items Balanced Look */
    .sidebar-dark .sidebar-menu li .nav-item {
        color: rgba(255,255,255,0.9) !important;
        transition: all 0.3s ease;
    }

    .sidebar-dark .sidebar-menu li .nav-item:hover,
    .sidebar-dark .sidebar-menu li .accordionItemContent a:hover {
        background-color: rgba(255,255,255,0.15) !important;
        color: #ffffff !important;
        border-radius: 8px;
        transform: translateX(5px);
    }

    .sidebar-dark .sidebar-menu li .nav-item.active,
    .sidebar-dark .sidebar-menu li .accordionItemContent a.active {
        background-color: rgba(255,255,255,0.25) !important;
        color: #ffffff !important;
        font-weight: 600;
        box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        border-radius: 8px;
    }

    /* Sidebar Icons */
    .sidebar-dark .sidebar-menu .ps__rail-y {
        background: transparent !important;
    }
    
    .sidebar-dark .text-lightest {
        color: rgba(255,255,255,0.7) !important;
    }
    
    .sidebar-dark .icon-arrow-down {
        color: rgba(255,255,255,0.8) !important;
    }

    /* Modern Widgets */
    .modern-widget-card {
        background: #ffffff;
        border-radius: 16px;
        padding: 24px;
        box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05), 0 2px 4px -1px rgba(0, 0, 0, 0.03);
        border: 1px solid #f1f5f9;
        transition: all 0.3s ease;
        position: relative;
        overflow: hidden;
        height: 100%;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .modern-widget-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
        border-color: color-mix(in srgb, var(--header_color), transparent 80%);
    }

    .modern-widget-title {
        font-size: 0.875rem;
        font-weight: 600;
        color: #64748b;
        margin-bottom: 0.5rem;
        text-transform: uppercase;
        letter-spacing: 0.05em;
    }

    .modern-widget-value {
        font-size: 1.875rem;
        font-weight: 800;
        color: #1e293b;
        line-height: 1.2;
    }

    .modern-widget-icon {
        width: 60px;
        height: 60px;
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        background: color-mix(in srgb, var(--header_color), white 90%);
        color: var(--header_color);
        font-size: 1.5rem;
        transition: all 0.3s ease;
    }

    .modern-widget-card:hover .modern-widget-icon {
        background: var(--header_color);
        color: #ffffff;
        transform: scale(1.1) rotate(5deg);
    }
    
    /* Global Background Override */
    .bg-additional-grey {
        background-color: #f1f5f9 !important;
    }
</style>
