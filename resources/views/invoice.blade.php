<!doctype html>
<html lang="en">

<head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

    <!-- Font Awesome Icons -->
    <link rel="stylesheet" href="{{ asset('vendor/css/all.min.css') }}">

    <link rel="stylesheet" href="{{ asset('vendor/css/select2.min.css') }}">

    <!-- Simple Line Icons -->
    <link rel="stylesheet" href="{{ asset('vendor/css/simple-line-icons.css') }}">

    <!-- Template CSS -->
    <link type="text/css" rel="stylesheet" media="all" href="{{ asset('css/main.css') }}">

    <title>@lang($pageTitle)</title>
    <meta name="msapplication-TileColor" content="#ffffff">
    <meta name="msapplication-TileImage" content="{{ $company->favicon_url }}">
    <meta name="theme-color" content="#ffffff">
    <link rel="icon" type="image/png" sizes="16x16" href="{{ $company->favicon_url }}">

    @include('sections.theme_css', ['company' => $company])

    @isset($activeSettingMenu)
        <style>
            .preloader-container {
                margin-left: 510px;
                width: calc(100% - 510px)
            }

        </style>
    @endisset

    @stack('styles')

    <style>
        :root {
            --fc-border-color: #E8EEF3;
            --fc-button-text-color: #99A5B5;
            --fc-button-border-color: #99A5B5;
            --fc-button-bg-color: #ffffff;
            --fc-button-active-bg-color: #171f29;
            --fc-today-bg-color: #f2f4f7;
        }

        .preloader-container {
            height: 100vh;
            width: 100%;
            margin-left: 0;
            margin-top: 0;
        }

        .rtl .preloader-container {
            margin-right: 0;
        }

        .fc a[data-navlink] {
            color: #99a5b5;
        }

    <link rel="stylesheet" href="{{ asset('css/invoice-premium.css') }}">
    <style>
        .invoice-table-wrapper {
            background: rgba(255, 255, 255, 0.4) !important;
            backdrop-filter: blur(4px);
            padding: 20px !important;
            border-radius: 12px;
        }
    </style>
</head>

<body id="body" class="h-100 bg-additional-grey {{ isRtl('rtl') }} premium-layout">

<!-- BODY WRAPPER START -->
<div class="clearfix body-wrapper animate-in">

    <!-- MAIN CONTAINER START -->
    <section class="bg-additional-grey" id="fullscreen">

        <div class="preloader-container d-flex justify-content-center align-items-center">
            <div class="spinner-border" role="status" aria-hidden="true"></div>
        </div>

        <x-app-title class="d-block d-lg-none" :pageTitle="$pageTitle"></x-app-title>

        <!-- CONTENT WRAPPER START -->
        <div class="container content-wrapper">
            <!-- INVOICE CARD START -->
            @if (!is_null($invoice->project) && !is_null($invoice->project->client) && !is_null($invoice->project->client->clientDetails))
                @php
                    $client = $invoice->project->client;
                @endphp
            @elseif(!is_null($invoice->client_id) && !is_null($invoice->clientDetails))
                @php
                    $client = $invoice->client;
                @endphp
            @endif

            <div class="invoice-header-actions no-print">
                <a href="{{ route('front.invoice_download', [md5($invoice->id)]) }}" class="invoice-action-btn btn-download-pdf">
                    <i class="fa fa-file-pdf"></i>
                    <span>Download PDF</span>
                </a>
                
                <button onclick="printThermal()" class="invoice-action-btn btn-print-thermal">
                    <i class="fa fa-receipt"></i>
                    <span>Thermal Print</span>
                </button>

                @if ($invoice->total > 0 && $invoice->status != 'paid' && $invoice->status != 'pending-confirmation' && $credentials->show_pay)
                    @if ($credentials->pesapal_status == 'active')
                        <button id="pesapalPaymentButton" class="invoice-action-btn btn-pay-now">
                            <i class="fa fa-credit-card"></i>
                            <span>Pay with Pesapal</span>
                        </button>
                    @endif
                @endif
            </div>

            <div class="border-0 card invoice premium">
                <!-- CARD BODY START -->
                <div class="card-body">

                    @if ($message = Session::get('success'))
                        <div class="alert alert-success alert-dismissable">
                            <button type="button" class="close" data-dismiss="alert"
                                    aria-hidden="true"></button>
                            <i class="fa fa-check"></i> {!! $message !!}
                        </div>
                            <?php Session::forget('success'); ?>
                    @endif

                    @if ($message = Session::get('error'))
                        <div class="alert alert-danger">
                            <button type="button" class="close" data-dismiss="alert"
                                    aria-hidden="true"></button>
                            {!! $message !!}
                        </div>
                            <?php Session::forget('error'); ?>
                    @endif

                    <div class="invoice-table-wrapper">
                        <table width="100%" class="___class_+?14___">
                            <tr class="inv-logo-heading">
                                <td><img src="{{ $company->invoiceSetting->logo_url }}"
                                         alt="{{ $company->company_name }}" id="logo"/></td>
                                <td align="right"
                                    class="mt-4 font-weight-bold f-21 text-dark text-uppercase mt-lg-0 mt-md-0">
                                    @lang('app.invoice')</td>
                            </tr>
                            <tr class="inv-num">
                                <td class="f-14 text-dark">
                                    <p class="mt-3 mb-0">
                                        {{ $company->company_name }}<br>
                                        @if (!is_null($company))
                                            {!! $invoice->address ? nl2br($invoice->address->address) : '' !!}<br>
                                            {{ $company->company_phone }}
                                        @endif
                                        @if ($invoiceSetting->show_gst == 'yes' && $invoice->address->tax_number)
                                            <br>{{ $invoice->address->tax_number }}
                                        @endif
                                    </p><br>
                                </td>
                                <td align="right">
                                    <table class="mt-3 inv-num-date text-dark f-13">
                                        <tr>
                                            <td class="bg-light-grey border-right-0 f-w-500">
                                                @lang('modules.invoices.invoiceNumber')</td>
                                            <td class="border-left-0">{{ $invoice->invoice_number }}</td>
                                        </tr>
                                        <tr>
                                            <td class="bg-light-grey border-right-0 f-w-500">
                                                @lang('modules.invoices.invoiceDate')</td>
                                            <td class="border-left-0">
                                                {{ $invoice->issue_date->translatedFormat($company->date_format) }}
                                            </td>
                                        </tr>
                                        @if (empty($invoice->order_id) && $invoice->status === 'unpaid' && $invoice->due_date->year > 1)
                                            <tr>
                                                <td class="bg-light-grey border-right-0 f-w-500">@lang('app.dueDate')
                                                </td>
                                                <td class="border-left-0">
                                                    {{ $invoice->due_date->translatedFormat($company->date_format) }}
                                                </td>
                                            </tr>
                                        @endif
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td height="20"></td>
                            </tr>
                        </table>
                        <table width="100%">
                            <tr class="inv-unpaid">
                                <td class="f-14 text-dark">
                                    <p class="mb-0 text-left">

                                        <span
                                            class="text-dark-grey font-weight-bold">@lang('modules.invoices.billedTo')</span><br>

                                        @if ($invoice->client && $invoice->client->name && $invoice->company->invoiceSetting->show_client_name == 'yes')
                                            {{ $invoice->client->name_salutation }}<br>
                                        @endif

                                        @if ($invoice->client && $invoice->client->email && $invoice->company->invoiceSetting->show_client_email == 'yes')
                                            {{ $invoice->client->email }}<br>
                                        @endif

                                        @if ($invoice->client && $invoice->client->mobile && $invoice->company->invoiceSetting->show_client_phone == 'yes')
                                            {{ $invoice->client->mobile_with_phonecode }}<br>
                                        @endif

                                        @if ($invoice->clientDetails && $invoice->clientDetails->company_name && $invoice->company->invoiceSetting->show_client_company_name == 'yes')
                                            {{ $invoice->clientDetails->company_name }}<br>
                                        @endif

                                        @if ($invoice->clientDetails && $invoice->clientDetails->address && $invoice->company->invoiceSetting->show_client_company_address == 'yes')
                                            {!! nl2br($invoice->clientDetails->address) !!}
                                        @endif


                                        @if ($invoiceSetting->show_gst == 'yes' && !is_null($client->clientDetails->gst_number))
                                            <br>
                                            @if ($client->clientDetails->tax_name)
                                                {{$client->clientDetails->tax_name}}
                                                : {{$client->clientDetails->gst_number}}
                                            @else
                                                @lang('app.gstIn'): {{ $client->clientDetails->gst_number }}
                                            @endif
                                        @endif

                                    </p>
                                </td>

                                @if ($invoice->show_shipping_address == 'yes')
                                    <td class="text-black f-14">
                                        <p class="mb-0 text-left"><span
                                                class="text-dark-grey ">@lang('app.shippingAddress')</span><br>
                                            {!! nl2br($client->clientDetails->shipping_address) !!}</p>
                                    </td>
                                @endif

                                <td align="right" class="mt-4 mt-lg-0 mt-md-0">
                                    @if($invoice->clientDetails->company_logo)
                                        <img src="{{ $invoice->clientDetails->image_url }}"
                                             alt="{{ $invoice->clientDetails->company_name }}" class="logo"
                                             style="height:50px;"/>
                                        <br><br><br>
                                    @endif
                                    <span
                                        class="premium-status {{ $invoice->status == 'partial' ? 'premium-status-partial' : '' }} {{ $invoice->status == 'paid' ? 'premium-status-paid' : '' }} {{ $invoice->status == 'unpaid' ? 'premium-status-unpaid' : '' }} rounded f-15 ">@lang('modules.invoices.' . $invoice->status)</span>
                                </td>
                            </tr>
                            <tr>
                                <td height="30" colspan="2"></td>
                            </tr>
                        </table>

                        <p class="mb-0">
                            @if (($invoiceSetting->show_project == 1) && isset($invoice->project->project_name))
                                <span
                                    class="text-dark-grey ">@lang('modules.invoices.projectName')</span>
                                <br>
                                {{ $invoice->project->project_name }}
                            @endif
                        </p>
                        <br><br>

                        <table width="100%" class="inv-desc d-none d-lg-table d-md-table table">
                            <thead>
                                <tr class="i-d-heading bg-light-grey text-dark-grey font-weight-bold">
                                    <td class="border-right-0">@lang('app.description')</td>
                                    @if ($invoiceSetting->hsn_sac_code_show)
                                        <td class="border-right-0 border-left-0"
                                            align="right">@lang('app.hsnSac')</td>
                                    @endif
                                    <td class="border-right-0 border-left-0" align="right">
                                        @lang('modules.invoices.qty')
                                    </td>
                                    <td class="border-right-0 border-left-0" align="right">
                                        @lang('modules.invoices.unitPrice')
                                        ({{ $invoice->currency->currency_code }})
                                    </td>
                                    <td class="border-left-0 border-right-0 "
                                        align="right">@lang('modules.invoices.tax')</td>
                                    <td class="border-left-0" align="right">
                                        @lang('modules.invoices.amount')
                                        ({{ $invoice->currency->currency_code }})
                                    </td>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach ($invoice->items->sortBy('field_order') as $item)
                                    @if ($item->type == 'item')
                                        <tr class="text-dark font-weight-semibold f-13">
                                            <td>{{ $item->item_name }}</td>
                                            @if ($invoiceSetting->hsn_sac_code_show)
                                                <td align="right">{{ $item->hsn_sac_code }}</td>
                                            @endif
                                            <td align="right">{{ $item->quantity }} @if($item->unit)
                                                    <br><span
                                                        class="f-11 text-dark-grey">{{ $item->unit->unit_type }}</span>
                                                @endif</td>
                                            <td align="right">
                                                {{ currency_format($item->unit_price, $invoice->currency_id, false) }}
                                            </td>
                                            <td align="right">{{ $item->tax_list }}</td>
                                            <td align="right">
                                                {{ currency_format($item->amount, $invoice->currency_id, false) }}
                                            </td>
                                        </tr>
                                        @if ($item->item_summary || $item->invoiceItemImage)
                                            <tr class="text-dark f-12">
                                                <td colspan="{{ $invoiceSetting->hsn_sac_code_show ? '6' : '5' }}"
                                                    class="border-bottom-0">
                                                    {!! nl2br(strip_tags($item->item_summary)) !!}
                                                    @if ($item->invoiceItemImage)
                                                        <p class="mt-2">
                                                            <a href="javascript:;" class="img-lightbox"
                                                               data-image-url="{{ $item->invoiceItemImage->file_url }}">
                                                                <img
                                                                    src="{{ $item->invoiceItemImage->file_url }}"
                                                                    width="80" height="80"
                                                                    class="img-thumbnail">
                                                            </a>
                                                        </p>
                                                    @endif
                                                </td>
                                            </tr>
                                        @endif
                                    @endif
                                @endforeach
                            </tbody>

                            <tfoot>
                                <tr>
                                    <td colspan="{{ $invoiceSetting->hsn_sac_code_show ? '4' : '3' }}"
                                        class="blank-td border-bottom-0 border-left-0 border-right-0"></td>
                                    <td class="p-0 border-right-0" align="right">
                                        <table width="100%">
                                            <tr class="text-dark-grey" align="right">
                                                <td class="w-50 border-top-0 border-left-0">
                                                    @lang('modules.invoices.subTotal')</td>
                                            </tr>
                                            @if ($discount != 0 && $discount != '')
                                                <tr class="text-dark-grey" align="right">
                                                    <td class="w-50 border-top-0 border-left-0">
                                                        @lang('modules.invoices.discount')</td>
                                                </tr>
                                            @endif
                                            @foreach ($taxes as $key => $tax)
                                                <tr class="text-dark-grey" align="right">
                                                    <td class="w-50 border-top-0 border-left-0">
                                                        {{ $key }}</td>
                                                </tr>
                                            @endforeach
                                            <tr class=" text-dark-grey font-weight-bold" align="right">
                                                <td class="w-50 border-bottom-0 border-left-0">
                                                    @lang('modules.invoices.total')</td>
                                            </tr>
                                            <tr class="bg-light-grey text-dark f-w-500 f-16" align="right">
                                                <td class="w-50 border-bottom-0 border-left-0">
                                                    @lang('modules.invoices.total')
                                                    @lang('modules.invoices.due')</td>
                                            </tr>
                                        </table>
                                    </td>
                                    <td class="p-0 border-left-0" align="right">
                                        <table width="100%">
                                            <tr class="text-dark-grey" align="right">
                                                <td class="border-top-0 border-right-0">
                                                    {{ currency_format($invoice->sub_total, $invoice->currency_id, false) }}
                                                </td>
                                            </tr>
                                            @if ($discount != 0 && $discount != '')
                                                <tr class="text-dark-grey" align="right">
                                                    <td class="border-top-0 border-right-0">
                                                        {{ currency_format($discount, $invoice->currency_id, false) }}</td>
                                                </tr>
                                            @endif
                                            @foreach ($taxes as $key => $tax)
                                                <tr class="text-dark-grey" align="right">
                                                    <td class="border-top-0 border-right-0">
                                                        {{ currency_format($tax, $invoice->currency_id, false) }}</td>
                                                </tr>
                                            @endforeach
                                            <tr class=" text-dark-grey font-weight-bold" align="right">
                                                <td class="border-bottom-0 border-right-0">
                                                    {{ currency_format($invoice->total, $invoice->currency_id, false) }}
                                                </td>
                                            </tr>
                                            <tr class="bg-light-grey text-dark f-w-500 f-16" align="right">
                                                <td class="border-bottom-0 border-right-0">
                                                    {{ currency_format($invoice->amountDue(), $invoice->currency_id, false) }}
                                                    {{ $invoice->currency->currency_code }}</td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                            </tfoot>
                        </table>
                        
                        <table width="100%" class="inv-desc-mob d-lg-none d-md-none">

                            @foreach ($invoice->items->sortBy('field_order') as $item)
                                @if ($item->type == 'item')
                                    <tr>
                                        <th width="50%" class="bg-light-grey text-dark-grey font-weight-bold">
                                            @lang('app.description')</th>
                                        <td class="p-0 ">
                                            <table>
                                                <tr width="100%" class="font-weight-semibold f-13">
                                                    <td class="border-left-0 border-right-0 border-top-0">
                                                        {{ $item->item_name }}</td>
                                                </tr>
                                                @if ($item->item_summary != '' || $item->invoiceItemImage)
                                                    <tr>
                                                        <td
                                                            class="border-left-0 border-right-0 border-bottom-0 f-12">
                                                            {!! nl2br(strip_tags($item->item_summary)) !!}
                                                            @if ($item->invoiceItemImage)
                                                                <p class="mt-2">
                                                                    <a href="javascript:;" class="img-lightbox"
                                                                       data-image-url="{{ $item->invoiceItemImage->file_url }}">
                                                                        <img
                                                                            src="{{ $item->invoiceItemImage->file_url }}"
                                                                            width="80" height="80"
                                                                            class="img-thumbnail">
                                                                    </a>
                                                                </p>
                                                            @endif
                                                        </td>
                                                    </tr>
                                                @endif
                                            </table>
                                        </td>
                                    </tr>
                                    <tr>
                                        <th width="50%" class="bg-light-grey text-dark-grey font-weight-bold">
                                            @lang('modules.invoices.qty')</th>
                                        <td width="50%">{{ $item->quantity }}</td>
                                    </tr>
                                    <tr>
                                        <th width="50%" class="bg-light-grey text-dark-grey font-weight-bold">
                                            @lang('modules.invoices.unitPrice')
                                            ({{ $invoice->currency->currency_code }})
                                        </th>
                                        <td width="50%">
                                            {{ currency_format($item->unit_price, $invoice->currency_id, false) }}</td>
                                    </tr>
                                    <tr>
                                        <th width="50%" class="bg-light-grey text-dark-grey font-weight-bold">
                                            @lang('modules.invoices.amount')
                                            ({{ $invoice->currency->currency_code }})
                                        </th>
                                        <td width="50%">{{ currency_format($item->amount, $invoice->currency_id, false) }}
                                        </td>
                                    </tr>
                                    <tr>
                                        <td height="3" class="p-0 " colspan="2"></td>
                                    </tr>
                                @endif
                            @endforeach

                            <tr>
                                <th width="50%" class="text-dark-grey font-weight-normal">
                                    @lang('modules.invoices.subTotal')
                                </th>
                                <td width="50%" class="text-dark-grey font-weight-normal">
                                    {{ currency_format($invoice->sub_total, $invoice->currency_id, false) }}</td>
                            </tr>
                            @if ($discount != 0 && $discount != '')
                                <tr>
                                    <th width="50%" class="text-dark-grey font-weight-normal">
                                        @lang('modules.invoices.discount')
                                    </th>
                                    <td width="50%" class="text-dark-grey font-weight-normal">
                                        {{ currency_format($discount, $invoice->currency_id, false) }}</td>
                                </tr>
                            @endif

                            @foreach ($taxes as $key => $tax)
                                <tr>
                                    <th width="50%" class="text-dark-grey font-weight-normal">
                                        {{ $key }}</th>
                                    <td width="50%" class="text-dark-grey font-weight-normal">
                                        {{ currency_format($tax, $invoice->currency_id, false) }}</td>
                                </tr>
                            @endforeach
                            <tr>
                                <th width="50%" class="text-dark-grey font-weight-bold">
                                    @lang('modules.invoices.total')</th>
                                <td width="50%" class="text-dark-grey font-weight-bold">
                                    {{ currency_format($invoice->total, $invoice->currency_id, false) }}</td>
                            </tr>
                            <tr>
                                <th width="50%" class="f-16 bg-light-grey text-dark font-weight-bold">
                                    @lang('modules.invoices.total')
                                    @lang('modules.invoices.due')</th>
                                <td width="50%" class="f-16 bg-light-grey text-dark font-weight-bold">
                                    {{ currency_format($invoice->amountDue(), $invoice->currency_id, false) }}
                                    {{ $invoice->currency->currency_code }}</td>
                            </tr>
                        </table>

                        @includeIf('invoices.payment_details')


                        <table class="inv-note">
                            <tr>
                                <td height="30" colspan="2"></td>
                            </tr>
                            <tr>
                                <td style="vertical-align: text-top">
                                    <table>
                                        <tr>@lang('app.note')</tr>
                                        <tr>
                                            <p class="text-dark-grey">{!! !empty($invoice->note) ? nl2br($invoice->note) : '--' !!}</p>
                                        </tr>
                                    </table>
                                </td>
                                <td align="right">
                                    <table>
                                        <tr>@lang('modules.invoiceSettings.invoiceTerms')</tr>
                                        <tr>
                                            <p class="text-dark-grey">{!! nl2br($invoiceSetting->invoice_terms) !!}
                                            </p>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            @if (isset($invoiceSetting->other_info))
                                <tr>
                                    <td align="vertical-align: text-top">
                                        <table>
                                            <tr>
                                                <p class="text-dark-grey">{!! nl2br($invoiceSetting->other_info) !!}
                                                </p>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                            @endif
                        </table>
                    </div>
                </div>
                <!-- CARD BODY END -->
                
            </div>
            <!-- INVOICE CARD END -->

        </div>
        <!-- CONTENT WRAPPER END -->


    </section>
    <!-- MAIN CONTAINER END -->
</div>
<!-- BODY WRAPPER END -->

<!-- also the modal itself -->
<div id="myModal" class="modal fade" tabindex="-1" role="dialog" aria-hidden="true">
    <div class="modal-dialog d-flex justify-content-center align-items-center modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="modelHeading">Modal title</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span
                        aria-hidden="true">×</span></button>
            </div>
            <div class="modal-body">
                {{__('app.loading')}}
            </div>
            <div class="modal-footer">
                <button type="button" class="mr-3 rounded btn-cancel" data-dismiss="modal">Close</button>
                <button type="button" class="rounded btn-primary">Save changes</button>
            </div>
        </div>
    </div>
</div>

<!-- Global Required Javascript -->
<script src="{{ asset('js/main.js') }}"></script>

<script>
    const MODAL_LG = '#myModal';
    const MODAL_HEADING = '#modelHeading';
    document.loading = '@lang('app.loading')';
    
    function printThermal() {
        const printWindow = window.open('', '', 'width=300,height=600');
        const invoiceContent = document.querySelector('.invoice-table-wrapper').cloneNode(true);
        
        printWindow.document.write('<html><head><title>Thermal Print</title>');
        printWindow.document.write('<style>');
        printWindow.document.write('body { width: 80mm; font-family: monospace; font-size: 10px; margin: 5mm; color: #000; }');
        printWindow.document.write('table { width: 100%; border-collapse: collapse; margin-bottom: 10px; }');
        printWindow.document.write('th, td { padding: 4px 2px; text-align: left; font-size: 9px; border-bottom: 1px dashed #eee; }');
        printWindow.document.write('.inv-logo-heading img { max-width: 40mm; }');
        printWindow.document.write('.bg-light-grey { background: none !important; }');
        printWindow.document.write('.no-print, .i-d-heading, thead { display: none; }');
        printWindow.document.write('tr { display: flex; justify-content: space-between; }');
        printWindow.document.write('td { border: none !important; }');
        printWindow.document.write('</style>');
        printWindow.document.write('</head><body>');
        printWindow.document.write(invoiceContent.innerHTML);
        printWindow.document.write('</body></html>');
        printWindow.document.close();
        
        setTimeout(() => {
            printWindow.print();
            printWindow.close();
        }, 500);
    }

    $('body').on('click', '.img-lightbox', function () {
        var imageUrl = $(this).data('image-url');
        const url = "{{ route('front.public.show_image') . '?image_url=' }}" + imageUrl;

        $(MODAL_LG + ' ' + MODAL_HEADING).html('...');
        $.ajaxModal(MODAL_LG, url);
    });

    $(window).on('load', function () {
        // Animate loader off screen
        init();
        $(".preloader-container").fadeOut("slow", function () {
            $(this).removeClass("d-flex");
        });
    });

    @if ($credentials->pesapal_status == 'active')
    $('body').on('click', '#pesapalPaymentButton', function () {
        $.easyBlockUI();
        $.easyAjax({
            url: "{{ route('pesapal.pay', [$invoice->id]) }}",
            type: "POST",
            data: {
                _token: '{{ csrf_token() }}'
            },
            success: function(response) {
                if(response.status == 'success' && response.action == 'redirect') {
                   window.location.href = response.url;
                }
            }
        });
    });
    @endif

</script>

</body>

</html>
