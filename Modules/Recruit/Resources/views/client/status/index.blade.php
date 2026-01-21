@extends('layouts.app')

@push('styles')
    <style>
        .status-chart-container {
            max-width: 600px;
            margin: 0 auto;
        }
        .status-card {
            transition: all 0.3s ease;
            cursor: pointer;
        }
        .status-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 16px rgba(0,0,0,0.1);
        }
    </style>
@endpush

@section('content')
    <div class="content-wrapper">
        <div class="d-flex flex-column w-tables rounded mt-3 bg-white">
            
            <x-cards.data :title="__('recruit::modules.client.applicationStatus')">
                
                <!-- Chart -->
                <div class="row mb-5">
                    <div class="col-12">
                        <div class="status-chart-container">
                            <canvas id="statusChart"></canvas>
                        </div>
                    </div>
                </div>

                <!-- Status Cards -->
                <div class="row" id="statusCards">
                    <!-- Will be populated by JavaScript -->
                </div>

                <!-- No Data Message -->
                <div id="noDataMessage" class="text-center py-5" style="display: none;">
                    <i class="fa fa-inbox f-40 text-muted mb-3"></i>
                    <p class="text-muted">@lang('recruit::modules.client.noApplications')</p>
                    <a href="{{ route('client.jobs.index') }}" class="btn btn-primary mt-3">
                        <i class="fa fa-briefcase mr-2"></i> @lang('recruit::modules.client.jobOpenings')
                    </a>
                </div>

            </x-cards.data>
        </div>
    </div>
@endsection

@push('scripts')
    <script src="https://cdn.jsdelivr.net/npm/chart.js@3.9.1/dist/chart.min.js"></script>
    <script>
        $(document).ready(function() {
            loadApplicationStatus();
        });

        function loadApplicationStatus() {
            $.ajax({
                url: '{{ route("client.jobs.application-status.data") }}',
                type: 'GET',
                success: function(response) {
                    if (response.data && response.data.length > 0) {
                        renderChart(response.data);
                        renderCards(response.data);
                    } else {
                        $('#statusChart').parent().parent().hide();
                        $('#noDataMessage').show();
                    }
                }
            });
        }

        function renderChart(data) {
            const labels = data.map(item => item.status);
            const values = data.map(item => item.count);
            const colors = data.map(item => item.color);

            const ctx = document.getElementById('statusChart').getContext('2d');
            new Chart(ctx, {
                type: 'doughnut',
                data: {
                    labels: labels,
                    datasets: [{
                        data: values,
                        backgroundColor: colors,
                        borderWidth: 2,
                        borderColor: '#fff'
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: true,
                    plugins: {
                        legend: {
                            position: 'bottom',
                            labels: {
                                padding: 20,
                                font: {
                                    size: 14
                                }
                            }
                        },
                        tooltip: {
                            callbacks: {
                                label: function(context) {
                                    const label = context.label || '';
                                    const value = context.parsed || 0;
                                    const total = context.dataset.data.reduce((a, b) => a + b, 0);
                                    const percentage = ((value / total) * 100).toFixed(1);
                                    return `${label}: ${value} (${percentage}%)`;
                                }
                            }
                        }
                    }
                }
            });
        }

        function renderCards(data) {
            const container = $('#statusCards');
            container.empty();

            data.forEach(item => {
                const card = `
                    <div class="col-md-4 mb-4">
                        <div class="card status-card border-0 shadow-sm">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <h6 class="text-muted mb-2">${item.status}</h6>
                                        <h2 class="mb-0 font-weight-bold">${item.count}</h2>
                                    </div>
                                    <div class="rounded-circle p-3" style="background-color: ${item.color}20;">
                                        <i class="fa fa-file-alt f-24" style="color: ${item.color};"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                `;
                container.append(card);
            });
        }
    </script>
@endpush
