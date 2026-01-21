@extends('layouts.app')

@section('content')

    <div class="content-wrapper">
        <div class="d-block d-lg-flex d-md-flex justify-content-between action-bar">
            <div id="table-actions" class="flex-grow-1 align-items-center">
                @if(in_array('admin', user_roles()) || user()->permission('add_research') == 'all')
                <x-forms.link-primary :link="route('research.projects.create')" class="mr-3 float-left" icon="plus">
                    Add Research Project
                </x-forms.link-primary>
                @endif
            </div>
        </div>

        <div class="d-flex flex-column w-100 tables-wrapper">
            <x-table class="table-head-custom table-hover">
                <x-slot name="thead">
                    <tr>
                        <th>ID</th>
                        <th>Title</th>
                        <th>Client</th>
                        <th>Status</th>
                        <th>Payment</th>
                        <th>Action</th>
                    </tr>
                </x-slot>

                @forelse($projects as $project)
                    <tr>
                        <td>{{ $project->id }}</td>
                        <td>
                            <a href="{{ route('research.projects.show', $project->id) }}" class="text-darkest-grey">
                                {{ ucfirst($project->title) }}
                            </a>
                        </td>
                        <td>
                            @if($project->client)
                                <x-employee-image :user="$project->client" />
                                <span class="ml-2">{{ $project->client->name }}</span>
                            @else
                                --
                            @endif
                        </td>
                        <td>
                            <x-status :value="$project->status" color="{{ $project->status == 'completed' ? 'green' : ($project->status == 'ongoing' ? 'blue' : 'red') }}" />
                        </td>
                        <td>
                            <x-status :value="$project->payment_status" color="{{ $project->payment_status == 'paid' ? 'green' : 'red' }}" />
                            @if($project->price > 0)
                                <br><small>{{ currency_format($project->price, $project->currency_id) }}</small>
                            @endif
                        </td>
                        <td>
                            <div class="task_view">
                                <a href="{{ route('research.projects.show', $project->id) }}" class="task_view_more d-flex align-items-center justify-content-center">
                                    <i class="fa fa-eye icons mr-2"></i> View
                                </a>
                            </div>
                        </td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="6">
                            <x-cards.no-record icon="list" :message="__('messages.noRecordFound')" />
                        </td>
                    </tr>
                @endforelse
            </x-table>
        </div>
    </div>

@endsection
