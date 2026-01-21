<html lang="en">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
    <title>@lang('app.invoice')</title>
    @php
        $color = $company->header_color ?? '#000000';
    @endphp
    <style>
        @page {
            size: 80mm auto; /* Attempt auto height for thermal roll */
            margin: 2mm;
        }
        body {
            font-family: 'Verdana', sans-serif;
            font-size: 10px;
            color: #000;
            width: 100%;
            margin: 0;
            padding: 5px;
        }
        .text-center { text-align: center; }
        .text-right { text-align: right; }
        .text-left { text-align: left; }
        .bold { font-weight: bold; }
        .mb-1 { margin-bottom: 5px; }
        .mt-1 { margin-top: 5px; }
        
        .header {
            text-align: center;
            margin-bottom: 10px;
            border-bottom: 1px dashed #000;
            padding-bottom: 5px;
        }
        .logo {
            max-width: 60px;
            max-height: 60px;
            margin-bottom: 5px;
        }
        .company-name {
            font-size: 14px;
            font-weight: bold;
            color: {{ $color }};
            text-transform: uppercase;
        }
        .meta {
            font-size: 9px;
            margin-bottom: 5px;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th {
            border-bottom: 1px solid #000;
            text-align: left;
            padding: 2px 0;
        }
        td {
            padding: 2px 0;
            vertical-align: top;
        }
        .item-name {
            font-weight: bold;
        }
        .totals-table {
            margin-top: 10px;
            border-top: 1px dashed #000;
            padding-top: 5px;
        }
        .totals-table td {
            text-align: right;
        }
        .footer {
            margin-top: 10px;
            text-align: center;
            font-size: 9px;
            border-top: 1px dashed #000;
            padding-top: 5px;
        }
    </style>
</head>
<body>
    <div class="header">
        @if($invoiceSetting->logo_url)
            <img src="{{ $invoiceSetting->logo_url }}" class="logo" />
        @endif
        <div class="company-name">{{ $company->company_name }}</div>
        <div>{!! nl2br($invoice->address->address) !!}</div>
        @if($invoice->address && $invoice->address->tax_number)
            <div>TIN/VRN: {{ $invoice->address->tax_number }}</div>
        @endif
        @if($company->company_phone)
            <div>Tel: {{ $company->company_phone }}</div>
        @endif
    </div>

    <div class="meta text-center">
        <div class="bold">RECEIPT / TAX INVOICE</div>
        <div>#{{ $invoice->invoice_number }}</div>
        <div>Date: {{ $invoice->issue_date->format($company->date_format) }}</div>
    </div>

    <table>
        <thead>
            <tr>
                <th style="width: 50%">Item</th>
                <th style="width: 15%" class="text-center">Qty</th>
                <th style="width: 35%" class="text-right">Amt</th>
            </tr>
        </thead>
        <tbody>
            @foreach($invoice->items as $item)
                <tr>
                    <td>
                        <div class="item-name">{{ $item->item_name }}</div>
                    </td>
                    <td class="text-center">{{ $item->quantity }}</td>
                    <td class="text-right">{{ currency_format($item->amount, $invoice->currency_id, false) }}</td>
                </tr>
            @endforeach
        </tbody>
    </table>

    <table class="totals-table">
        <tr>
            <td>Subtotal:</td>
            <td>{{ currency_format($invoice->sub_total, $invoice->currency_id, false) }}</td>
        </tr>
        @if($discount > 0)
        <tr>
            <td>Discount:</td>
            <td>-{{ currency_format($discount, $invoice->currency_id, false) }}</td>
        </tr>
        @endif
        @foreach($taxes as $key => $tax)
        <tr>
            <td>{{ $key }}:</td>
            <td>{{ currency_format($tax, $invoice->currency_id, false) }}</td>
        </tr>
        @endforeach
        <tr class="bold" style="font-size: 12px;">
            <td>TOTAL:</td>
            <td>{{ currency_format($invoice->total, $invoice->currency_id, false) }} {{ $invoice->currency->currency_code }}</td>
        </tr>
    </table>

    <div class="footer">
        <div>Thank you for your business!</div>
        <div>Powered by Antigravity</div>
    </div>
</body>
</html>
