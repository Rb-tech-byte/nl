@extends('layouts.app')

@push('styles')
    <script src="{{ asset('vendor/jquery/frappe-charts.min.iife.js') }}"></script>
    <script src="{{ asset('vendor/jquery/Chart.min.js') }}"></script>
    <style>
        .welcome-header {
            margin-bottom: 2rem;
        }

        .welcome-title {
            font-size: 1.875rem;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 0.5rem;
            letter-spacing: -0.025em;
        }

        .welcome-subtitle {
            font-size: 1rem;
            color: #64748b;
        }

        .stat-card-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2.5rem;
        }

        .stat-card {
            background: white;
            border-radius: 1rem;
            padding: 1.5rem;
            position: relative;
            overflow: hidden;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            text-decoration: none !important;
            display: block;
            border: 1px solid #f1f5f9;
        }

        .stat-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
        }

        .stat-card.gradient-purple { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        .stat-card.gradient-blue { background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%); color: white; }
        .stat-card.gradient-teal { background: linear-gradient(135deg, #14b8a6 0%, #0d9488 100%); color: white; }
        .stat-card.gradient-rose { background: linear-gradient(135deg, #f43f5e 0%, #e11d48 100%); color: white; }
        .stat-card.gradient-orange { background: linear-gradient(135deg, #FF9966 0%, #FF5E62 100%); color: white; }

        .stat-icon-wrapper {
            position: absolute;
            top: 1.25rem;
            right: 1.25rem;
            opacity: 0.2;
            font-size: 3rem;
        }

        .stat-title {
            font-size: 0.875rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            margin-bottom: 0.5rem;
            opacity: 0.9;
        }

        .stat-value {
            font-size: 2.25rem;
            font-weight: 800;
            line-height: 1;
        }

        .stat-meta {
            margin-top: 1rem;
            font-size: 0.875rem;
            opacity: 0.8;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .dashboard-section-title {
            font-size: 1.25rem;
            font-weight: 700;
            color: #334155;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .dashboard-section-title i {
            color: #6366f1;
        }

        /* Milestone table styles removed to use global table */
        .milestone-detail {
            font-weight: 600;
            color: #1e293b;
        }
        
        .currency-value {
            font-weight: 700;
            color: #059669;
        }

        .project-link {
            font-size: 0.875rem;
            color: #64748b;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .project-link:hover {
            color: #3b82f6;
        }
    </style>
@endpush

@section('content')
    <div class="modern-layout">
        
        <!-- Welcome Header -->
        <div class="welcome-header">
            <h1 class="welcome-title">Overview</h1>
            <p class="welcome-subtitle">Welcome back! Here's what's happening with your projects today.</p>
        </div>

        <!-- Stats Grid -->
        <div class="stat-card-container">
            @if (in_array('projects', user_modules()))
                <a href="{{ route('projects.index') }}?status=all" class="stat-card gradient-purple">
                    <div class="stat-icon-wrapper"><i class="fas fa-layer-group"></i></div>
                    <div class="stat-title">@lang('modules.dashboard.totalProjects')</div>
                    <div class="stat-value">{{ $counts->totalProjects }}</div>
                    <div class="stat-meta"><i class="fas fa-arrow-right"></i> View Projects</div>
                </a>
            @endif

            @if (in_array('tickets', user_modules()))
                <a href="{{ route('tickets.index') }}" class="stat-card gradient-blue">
                    <div class="stat-icon-wrapper"><i class="fas fa-ticket-alt"></i></div>
                    <div class="stat-title">@lang('modules.dashboard.totalUnresolvedTickets')</div>
                    <div class="stat-value">{{ floor($counts->totalUnResolvedTickets) }}</div>
                    <div class="stat-meta"><i class="fas fa-exclamation-circle"></i> Needs Attention</div>
                </a>
            @endif

            @if (in_array('contracts', user_modules()))
                <a href="{{ route('contracts.index') }}?signed=yes" class="stat-card gradient-teal">
                    <div class="stat-icon-wrapper"><i class="fas fa-file-signature"></i></div>
                    <div class="stat-title">@lang('modules.dashboard.totalContractsSigned')</div>
                    <div class="stat-value">{{ $totalContractsSigned }}</div>
                    <div class="stat-meta"><i class="fas fa-check-circle"></i> Active Contracts</div>
                </a>
            @endif

            @if (in_array('invoices', user_modules()))
                <div class="stat-card gradient-rose" style="cursor: default;">
                     <div class="stat-icon-wrapper"><i class="fas fa-file-invoice-dollar"></i></div>
                     <div class="stat-title">@lang('app.menu.invoices')</div>
                     <div class="d-flex justify-content-between align-items-end mt-2">
                        <div>
                             <a href="{{ route('invoices.index') . '?status=paid' }}" class="text-white" style="opacity:1;">
                                <div style="font-size: 1.5rem; font-weight:800;">{{ $totalPaidInvoice }}</div>
                                <div style="font-size: 0.75rem; opacity:0.8;">@lang('modules.dashboard.totalPaidInvoices')</div>
                             </a>
                        </div>
                        <div class="text-right">
                             <a href="{{ route('invoices.index') . '?status=pending' }}" class="text-white" style="opacity:1;">
                                <div style="font-size: 1.5rem; font-weight:800;">{{ $totalUnPaidInvoice }}</div>
                                <div style="font-size: 0.75rem; opacity:0.8;">@lang('modules.dashboard.totalUnpaidInvoices')</div>
                             </a>
                        </div>
                     </div>
                </div>
            @endif
            <!-- Orders Card -->
            @if (in_array('orders', user_modules()))
                <a href="{{ route('orders.index') }}" class="stat-card gradient-orange">
                    <div class="stat-icon-wrapper"><i class="fas fa-shopping-cart"></i></div>
                    <div class="stat-title">@lang('app.menu.orders')</div>
                    <div class="stat-value">{{ $totalOrders }}</div>
                    <div class="stat-meta"><i class="fas fa-arrow-right"></i> View Orders</div>
                </a>
            @endif
        </div>

        <div class="row">
            <!-- Project Status Chart -->
            @if (in_array('projects', user_modules()))
                <div class="col-lg-6 mb-4">
                    <div class="modern-card h-100">
                        <div class="dashboard-section-title">
                            <i class="fas fa-chart-pie"></i> @lang('modules.dashboard.statusWiseProject')
                            @if (array_sum($statusWiseProject['values']) > 0)
                                <a href="javascript:;" class="ml-auto text-muted piechart-full-screen" data-chart-id="status-wise-project" data-chart-data="{{ json_encode($statusWiseProject) }}"><i class="fas fa-expand"></i></a>
                            @endif
                        </div>
                        <div style="position: relative; height: 300px;">
                            <x-pie-chart id="project-chart" :labels="$statusWiseProject['labels']"
                                         :values="$statusWiseProject['values']" :colors="$statusWiseProject['colors']"
                                         height="300"
                                         width="300"/>
                        </div>
                    </div>
                </div>
            @endif

            <!-- Invoice Status Chart -->
            @if (in_array('invoices', user_modules()))
                <div class="col-lg-6 mb-4">
                    <div class="modern-card h-100">
                        <div class="dashboard-section-title">
                            <i class="fas fa-chart-bar"></i> Invoice Status
                            @if (array_sum($statusWiseInvoice['values']) > 0)
                                <a href="javascript:;" class="ml-auto text-muted piechart-full-screen" data-chart-id="status-wise-invoice" data-chart-data="{{ json_encode($statusWiseInvoice) }}"><i class="fas fa-expand"></i></a>
                            @endif
                        </div>
                        <div style="position: relative; height: 300px;">
                             <x-pie-chart id="invoice-chart" :labels="$statusWiseInvoice['labels']"
                                         :values="$statusWiseInvoice['values']" :colors="$statusWiseInvoice['colors']"
                                         height="300"
                                         width="300"/>
                        </div>
                    </div>
                </div>
            @endif

            <!-- Pending Milestones -->
            @if (in_array('projects', user_modules()) && $viewMilestonePermission != 'none')
                <div class="col-12 mb-4">
                    <div class="modern-card h-100">
                        <div class="dashboard-section-title">
                            <i class="fas fa-flag"></i> @lang('modules.dashboard.pendingMilestone')
                        </div>
                        
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead>
                                    <tr>
                                        <th>#</th>
                                        <th>@lang('modules.projects.milestoneTitle')</th>
                                        <th>@lang('modules.projects.milestoneCost')</th>
                                        <th>@lang('app.project')</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @forelse($pendingMilestone as $key => $item)
                                        <tr>
                                            <td>{{ $key + 1 }}</td>
                                            <td>
                                                <a href="javascript:;" class="milestone-detail milestone-title"
                                                   data-milestone-id="{{ $item->id }}">{{ $item->milestone_title }}</a>
                                            </td>
                                            <td>
                                                <span class="currency-value">
                                                    @if (!is_null($item->currency_id))
                                                        {{ $item->currency->currency_symbol . $item->cost }}
                                                    @else
                                                        {{ $item->cost }}
                                                    @endif
                                                </span>
                                            </td>
                                            <td>
                                                <a href="{{ route('projects.show', [$item->project_id]) }}" class="project-link">
                                                    <i class="fas fa-folder"></i> {{ Str::limit($item->project->project_name, 20) }}
                                                </a>
                                            </td>
                                        </tr>
                                    @empty
                                        <tr>
                                            <td colspan="4" class="text-center py-5">
                                                <div class="text-muted">
                                                    <i class="fas fa-clipboard-check mb-2" style="font-size: 2rem;"></i>
                                                    <p>@lang('messages.noRecordFound')</p>
                                                </div>
                                            </td>
                                        </tr>
                                    @endforelse
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            @endif
        </div>
    </div>
@endsection

@push('scripts')
    <script>
        $('body').on('click', '.milestone-detail', function () {
            const id = $(this).data('milestone-id');
            let url = "{{ route('milestones.show', ':id') }}";
            url = url.replace(':id', id);
            $(MODAL_XL + ' ' + MODAL_HEADING).html('...');
            $.ajaxModal(MODAL_XL, url);
        });
    </script>
@endpush
