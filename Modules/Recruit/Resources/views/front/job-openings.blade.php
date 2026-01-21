@if ($messageforAdmin != null)
    <!-- Alert to admin Start -->
    <div class="row alert">
        <div class="col-md-12 mb-3">
            <div class="bg-white rounded overflow-auto border-grey">
                <div class="col-md-12 mt-3 pb-4 success-message">
                    <p class="text-dark-grey mb-0 text-justify">{{ $messageforAdmin }}</p>
                </div>
            </div>
        </div>
    </div>
    <!-- Alert to admin End -->
@else
    @extends('recruit::layouts.front')
    
    @push('styles')
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: {{ $recruitSetting->primary_color ?? '#4f46e5' }};
            --primary-dark: {{ $recruitSetting->primary_color ?? '#4338ca' }};
            --primary-light: {{ $recruitSetting->primary_color ?? '#6366f1' }}33;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            color: #1e293b;
            min-height: 100vh;
            position: relative;
        }

        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: 
                radial-gradient(circle at 20% 50%, rgba(120, 119, 198, 0.3), transparent 50%),
                radial-gradient(circle at 80% 80%, rgba(99, 102, 241, 0.3), transparent 50%),
                radial-gradient(circle at 40% 20%, rgba(167, 139, 250, 0.3), transparent 50%);
            pointer-events: none;
            z-index: 0;
        }

        .main-container {
            position: relative;
            z-index: 1;
            padding: 2rem 0;
        }

        /* Header Styles */
        .hero-header {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 24px;
            padding: 3rem 2rem;
            margin-bottom: 2rem;
            box-shadow: 
                0 20px 25px -5px rgba(0, 0, 0, 0.1),
                0 10px 10px -5px rgba(0, 0, 0, 0.04);
            border: 1px solid rgba(255, 255, 255, 0.8);
        }

        .company-logo-container {
            text-align: center;
            margin-bottom: 2rem;
        }

        .company-logo-header {
            height: 80px;
            width: auto;
            max-width: 200px;
            border-radius: 16px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease;
        }

        .company-logo-header:hover {
            transform: scale(1.05);
        }

        .hero-title {
            font-size: 2.5rem;
            font-weight: 800;
            background: linear-gradient(135deg, var(--primary-color), var(--primary-dark));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 1rem;
            text-align: center;
        }

        .hero-subtitle {
            font-size: 1.125rem;
            color: #64748b;
            text-align: center;
            max-width: 600px;
            margin: 0 auto;
        }

        /* Filter Section */
        .filter-container {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 20px;
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.8);
        }

        .filter-title {
            font-size: 1.25rem;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .filter-title i {
            color: var(--primary-color);
        }

        .filter-select {
            background: white;
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            padding: 0.75rem 1rem;
            font-size: 0.95rem;
            color: #334155;
            transition: all 0.3s ease;
            width: 100%;
            cursor: pointer;
        }

        .filter-select:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px var(--primary-light);
        }

        .filter-select:hover {
            border-color: var(--primary-color);
        }

        .filter-label {
            font-weight: 600;
            color: #475569;
            margin-bottom: 0.5rem;
            font-size: 0.875rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        /* Job Cards Grid */
        .jobs-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .job-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 20px;
            padding: 2rem;
            border: 2px solid transparent;
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            cursor: pointer;
            position: relative;
            overflow: hidden;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
        }

        .job-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--primary-color), var(--primary-light));
            transform: scaleX(0);
            transform-origin: left;
            transition: transform 0.4s ease;
        }

        .job-card:hover {
            transform: translateY(-8px);
            border-color: var(--primary-color);
            box-shadow: 
                0 20px 25px -5px rgba(0, 0, 0, 0.1),
                0 10px 10px -5px rgba(0, 0, 0, 0.04);
        }

        .job-card:hover::before {
            transform: scaleX(1);
        }

        .job-card-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1.5rem;
        }

        .job-title {
            font-size: 1.375rem;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 0.5rem;
            line-height: 1.3;
        }

        .job-company {
            font-size: 0.95rem;
            color: #64748b;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .job-company i {
            color: var(--primary-color);
        }

        .badge-applied {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 50px;
            font-size: 0.8rem;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% {
                box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
            }
            50% {
                box-shadow: 0 4px 20px rgba(16, 185, 129, 0.5);
            }
        }

        .job-badges {
            display: flex;
            flex-wrap: wrap;
            gap: 0.75rem;
            margin-bottom: 1.5rem;
        }

        .job-badge {
            background: linear-gradient(135deg, #f1f5f9, #e2e8f0);
            color: #475569;
            padding: 0.5rem 1rem;
            border-radius: 50px;
            font-size: 0.85rem;
            font-weight: 500;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            transition: all 0.3s ease;
        }

        .job-badge:hover {
            background: linear-gradient(135deg, var(--primary-light), var(--primary-color));
            color: white;
            transform: translateY(-2px);
        }

        .job-badge i {
            font-size: 0.9rem;
        }

        .job-location {
            color: #64748b;
            font-size: 0.95rem;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .job-location i {
            color: var(--primary-color);
        }

        .job-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 1.5rem;
            border-top: 2px solid #f1f5f9;
            margin-top: 1.5rem;
        }

        .job-date {
            font-size: 0.85rem;
            color: #94a3b8;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .btn-apply {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-dark));
            color: white;
            padding: 0.75rem 1.5rem;
            border-radius: 50px;
            font-weight: 600;
            font-size: 0.95rem;
            border: none;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.3);
        }

        .btn-apply:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(79, 70, 229, 0.4);
        }

        .btn-apply:active {
            transform: translateY(0);
        }

        .btn-applied {
            background: linear-gradient(135deg, #94a3b8, #64748b);
            color: white;
            padding: 0.75rem 1.5rem;
            border-radius: 50px;
            font-weight: 600;
            font-size: 0.95rem;
            border: none;
            cursor: not-allowed;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            opacity: 0.7;
        }

        .btn-view-details {
            background: white;
            color: var(--primary-color);
            padding: 0.75rem 1.5rem;
            border-radius: 50px;
            font-weight: 600;
            font-size: 0.95rem;
            border: 2px solid var(--primary-color);
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            text-decoration: none;
        }

        .btn-view-details:hover {
            background: var(--primary-color);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(79, 70, 229, 0.3);
        }

        /* Job Detail Modal */
        .job-detail-container {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.8);
        }

        .job-detail-header {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-dark));
            color: white;
            padding: 2rem;
            border-radius: 16px;
            margin-bottom: 2rem;
        }

        .job-detail-title {
            font-size: 2rem;
            font-weight: 800;
            margin-bottom: 1rem;
        }

        .job-detail-meta {
            display: flex;
            flex-wrap: wrap;
            gap: 1.5rem;
            font-size: 0.95rem;
        }

        .job-detail-meta span {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .job-section {
            margin-bottom: 2rem;
        }

        .job-section-title {
            font-size: 1.25rem;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .job-section-title i {
            color: var(--primary-color);
        }

        .job-description {
            color: #475569;
            line-height: 1.8;
            font-size: 1rem;
        }

        .skills-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 0.75rem;
        }

        .skill-tag {
            background: linear-gradient(135deg, #f0f9ff, #e0f2fe);
            color: #0369a1;
            padding: 0.5rem 1rem;
            border-radius: 50px;
            font-weight: 600;
            font-size: 0.9rem;
            border: 2px solid #bae6fd;
        }

        /* No Results */
        .no-results {
            text-align: center;
            padding: 4rem 2rem;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 20px;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
        }

        .no-results i {
            font-size: 4rem;
            color: #cbd5e1;
            margin-bottom: 1rem;
        }

        .no-results h3 {
            font-size: 1.5rem;
            font-weight: 700;
            color: #475569;
            margin-bottom: 0.5rem;
        }

        .no-results p {
            color: #94a3b8;
            font-size: 1rem;
        }

        /* Loading Animation */
        .loading-spinner {
            display: inline-block;
            width: 40px;
            height: 40px;
            border: 4px solid rgba(79, 70, 229, 0.1);
            border-radius: 50%;
            border-top-color: var(--primary-color);
            animation: spin 1s ease-in-out infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        /* Responsive */
        @media (max-width: 768px) {
            .hero-title {
                font-size: 1.875rem;
            }

            .jobs-grid {
                grid-template-columns: 1fr;
            }

            .job-footer {
                flex-direction: column;
                gap: 1rem;
                align-items: stretch;
            }

            .btn-apply,
            .btn-applied,
            .btn-view-details {
                width: 100%;
                justify-content: center;
            }
        }

        /* Smooth Scrolling */
        html {
            scroll-behavior: smooth;
        }

        /* Selection */
        ::selection {
            background: var(--primary-color);
            color: white;
        }

        /* ========== ENHANCED ANIMATIONS ========== */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes slideInLeft {
            from {
                opacity: 0;
                transform: translateX(-30px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        @keyframes float {
            0%, 100% {
                transform: translateY(0px);
            }
            50% {
                transform: translateY(-10px);
            }
        }

        @keyframes shimmer {
            0% {
                background-position: -1000px 0;
            }
            100% {
                background-position: 1000px 0;
            }
        }

        /* Apply animations */
        .hero-header {
            animation: fadeInUp 0.8s ease-out;
        }

        .filter-container {
            animation: fadeInUp 0.8s ease-out 0.2s backwards;
        }

        .job-card {
            animation: fadeInUp 0.6s ease-out backwards;
        }

        .job-card:nth-child(1) { animation-delay: 0.1s; }
        .job-card:nth-child(2) { animation-delay: 0.2s; }
        .job-card:nth-child(3) { animation-delay: 0.3s; }
        .job-card:nth-child(4) { animation-delay: 0.4s; }
        .job-card:nth-child(5) { animation-delay: 0.5s; }
        .job-card:nth-child(6) { animation-delay: 0.6s; }

        .company-logo-header {
            animation: float 3s ease-in-out infinite;
        }

        /* Enhanced hover effects */
        .job-card {
            position: relative;
            overflow: hidden;
        }

        .job-card::after {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(
                90deg,
                transparent,
                rgba(255, 255, 255, 0.3),
                transparent
            );
            transition: left 0.5s;
        }

        .job-card:hover::after {
            left: 100%;
        }

        /* Pulsing badge */
        .badge-applied::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 100%;
            height: 100%;
            background: inherit;
            border-radius: inherit;
            animation: pulse-ring 2s infinite;
            opacity: 0;
        }

        .badge-applied {
            position: relative;
        }

        @keyframes pulse-ring {
            0% {
                transform: translate(-50%, -50%) scale(1);
                opacity: 0.5;
            }
            100% {
                transform: translate(-50%, -50%) scale(1.5);
                opacity: 0;
            }
        }

        /* Filter select enhanced */
        .filter-select {
            position: relative;
        }

        .filter-select:focus {
            animation: shake 0.3s;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            75% { transform: translateX(5px); }
        }

        /* Button ripple effect */
        .btn-apply,
        .btn-view-details {
            position: relative;
            overflow: hidden;
        }

        .btn-apply::before,
        .btn-view-details::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 0;
            height: 0;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.5);
            transform: translate(-50%, -50%);
            transition: width 0.6s, height 0.6s;
        }

        .btn-apply:active::before,
        .btn-view-details:active::before {
            width: 300px;
            height: 300px;
        }

        /* Job badge hover animation */
        .job-badge {
            position: relative;
            overflow: hidden;
        }

        .job-badge::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(
                90deg,
                transparent,
                rgba(255, 255, 255, 0.4),
                transparent
            );
            transition: left 0.5s;
        }

        .job-badge:hover::before {
            left: 100%;
        }

        /* Loading spinner enhanced */
        .loading-spinner {
            position: relative;
        }

        .loading-spinner::after {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 30px;
            height: 30px;
            border: 3px solid rgba(79, 70, 229, 0.2);
            border-radius: 50%;
            border-top-color: transparent;
            transform: translate(-50%, -50%);
            animation: spin 1.5s linear infinite reverse;
        }

        /* Scroll reveal */
        .scroll-reveal {
            opacity: 0;
            transform: translateY(30px);
            transition: all 0.6s ease-out;
        }

        .scroll-reveal.revealed {
            opacity: 1;
            transform: translateY(0);
        }

        /* Stats counter animation */
        @keyframes countUp {
            from {
                opacity: 0;
                transform: scale(0.5);
            }
            to {
                opacity: 1;
                transform: scale(1);
            }
        }

        /* Gradient text shimmer */
        .hero-title {
            background-size: 200% auto;
            animation: shimmer 3s linear infinite;
        }

        /* Card shadow pulse on hover */
        @keyframes shadow-pulse {
            0%, 100% {
                box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
            }
            50% {
                box-shadow: 0 25px 35px -5px rgba(79, 70, 229, 0.3);
            }
        }

        .job-card:hover {
            animation: shadow-pulse 2s infinite;
        }

        /* Smooth page transitions */
        .page-transition {
            animation: fadeIn 0.5s ease-in;
        }
    </style>
    @endpush

    @section('content')
    <div class="main-container page-transition">
        <div class="container">
            
            <!-- Hero Header -->
            <div class="hero-header">
                @if($setting->logo)
                    <div class="company-logo-container">
                        <img src="{{ $setting->logo_url }}" alt="{{ $companyName }}" class="company-logo-header">
                    </div>
                @endif
                <h1 class="hero-title">Discover Your Dream Career</h1>
                <p class="hero-subtitle">Join our team and be part of something amazing. Explore exciting opportunities that match your skills and aspirations.</p>
            </div>

            <!-- Filter Section -->
            <div class="filter-container">
                <h2 class="filter-title">
                    <i class="fas fa-filter"></i>
                    Filter Jobs
                </h2>
                <div class="row">
                    <div class="col-md-3 mb-3">
                        <label class="filter-label">Department</label>
                        <select class="filter-select" id="department_id">
                            <option value="all">All Departments</option>
                            @foreach($departments as $department)
                                <option value="{{ $department->id }}">{{ $department->team_name }}</option>
                            @endforeach
                        </select>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="filter-label">Job Type</label>
                        <select class="filter-select" id="job_type_id">
                            <option value="all">All Types</option>
                            @foreach($jobTypes as $jobType)
                                <option value="{{ $jobType->id }}">{{ $jobType->job_type }}</option>
                            @endforeach
                        </select>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="filter-label">Experience</label>
                        <select class="filter-select" id="work_experience_id">
                            <option value="all">All Levels</option>
                            @foreach($workExperiences as $experience)
                                <option value="{{ $experience->id }}">{{ $experience->work_experience }}</option>
                            @endforeach
                        </select>
                    </div>
                    <div class="col-md-3 mb-3">
                        <label class="filter-label">Location</label>
                        <select class="filter-select" id="remote_job">
                            <option value="all">All Locations</option>
                            <option value="1">Remote</option>
                            <option value="0">On-site</option>
                        </select>
                    </div>
                </div>
            </div>

            <!-- Jobs Grid -->
            <div id="jobs-container">
                <div class="jobs-grid" id="job-list">
                    <!-- Jobs will be loaded here -->
                </div>
            </div>

            <!-- Job Detail Section -->
            <div id="job-detail-section" style="display: none;">
                <div class="job-detail-container" id="job-detail-content">
                    <!-- Job details will be loaded here -->
                </div>
            </div>

        </div>
    </div>
    @endsection

    @push('scripts')
    <script>
        // Initialize applied job IDs globally
        window.appliedJobIds = {!! json_encode($appliedJobIds ?? []) !!};

        $(document).ready(function() {
            // Load initial jobs
            fetchJobs();

            // Filter change handlers
            $('#department_id, #job_type_id, #work_experience_id, #remote_job').on('change', function() {
                fetchJobs();
            });
        });

        function fetchJobs() {
            const departmentId = $('#department_id').val();
            const jobTypeId = $('#job_type_id').val();
            const workExperienceId = $('#work_experience_id').val();
            const remoteJob = $('#remote_job').val();

            $('#job-list').html('<div class="text-center py-5"><div class="loading-spinner"></div></div>');

            $.ajax({
                url: '{{ route("job-opening.fetch_job", $company->hash) }}',
                type: 'GET',
                data: {
                    department_id: departmentId,
                    job_type_id: jobTypeId,
                    work_experience_id: workExperienceId,
                    remote_job: remoteJob
                },
                success: function(response) {
                    if (response.status === 'success') {
                        // Update applied job IDs from response
                        if (response.data && response.data.appliedJobIds) {
                            window.appliedJobIds = response.data.appliedJobIds;
                        }
                        
                        renderJobs(response.data.locations);
                        if (response.firstjob) {
                            $('#job-detail-content').html(response.firstjob);
                        }
                    }
                },
                error: function() {
                    $('#job-list').html(`
                        <div class="no-results">
                            <i class="fas fa-exclamation-circle"></i>
                            <h3>Oops! Something went wrong</h3>
                            <p>Please try again later</p>
                        </div>
                    `);
                }
            });
        }

        function renderJobs(locations) {
            let html = '';

            if (!locations || locations.length === 0) {
                html = `
                    <div class="no-results">
                        <i class="fas fa-briefcase"></i>
                        <h3>No Jobs Found</h3>
                        <p>Try adjusting your filters to see more results</p>
                    </div>
                `;
            } else {
                // Get applied job IDs from the response data or use empty array
                const appliedJobIds = window.appliedJobIds || [];

                locations.forEach(locationData => {

                    if (locationData.job) {
                        const job = locationData.job;
                        const location = locationData.location;
                        // Use loose equality to handle string/integer mismatches
                        const isApplied = appliedJobIds.some(id => id == job.id);

                        html += `
                            <div class="job-card" onclick="openJobDetail(${job.id}, ${locationData.company_address_id})">
                                <div class="job-card-header">
                                    <div style="flex: 1;">
                                        <h3 class="job-title">${job.title}</h3>
                                        <div class="job-company">
                                            <i class="fas fa-building"></i>
                                            ${job.team ? job.team.team_name : ''}
                                        </div>
                                    </div>
                                    ${isApplied ? '<span class="badge-applied"><i class="fas fa-check-circle"></i> Applied</span>' : ''}
                                </div>

                                <div class="job-badges">
                                    <span class="job-badge">
                                        <i class="fas fa-briefcase"></i>
                                        ${job.job_type ? job.job_type.job_type : ''}
                                    </span>
                                    ${job.remote_job == 1 ? '<span class="job-badge"><i class="fas fa-laptop"></i> Remote</span>' : ''}
                                </div>

                                <div class="job-location">
                                    <i class="fas fa-map-marker-alt"></i>
                                    ${location ? location.location : 'Not specified'}
                                </div>

                                <div class="job-footer">
                                    <div class="job-date">
                                        <i class="fas fa-clock"></i>
                                        Posted recently
                                    </div>
                                    ${isApplied ? 
                                        '<button class="btn-applied" disabled><i class="fas fa-check"></i> Applied</button>' :
                                        `<a href="{{ url('/job-apply') }}/${job.slug}/${location ? location.id : '0'}/{{ $company->hash }}" class="btn-apply"><i class="fas fa-paper-plane"></i> Apply Now</a>`
                                    }
                                </div>
                            </div>
                        `;
                    }
                });
            }

            $('#job-list').html(html);
        }

        function openJobDetail(jobId, locationId) {
            $.ajax({
                url: '{{ route("front.job_details_modal") }}',
                type: 'GET',
                data: {
                    id: jobId,
                    locationId: locationId,
                    slug: '{{ $company->hash }}'
                },
                success: function(response) {
                    $('#job-detail-content').html(response);
                    $('#job-detail-section').slideDown();
                    $('html, body').animate({
                        scrollTop: $('#job-detail-section').offset().top - 100
                    }, 500);
                }
            });
        }
    </script>
    @endpush
@endif
