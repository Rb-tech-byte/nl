<?php

namespace App\DataTransferObjects;

use Illuminate\Http\Request;
use Illuminate\Http\UploadedFile;

class ClientDTO extends BaseDTO
{
    public function __construct(
        public readonly string $name,
        public readonly ?string $email = null,
        public readonly ?string $password = null,
        public readonly ?int $country_id = null,
        public readonly ?string $gender = null,
        public readonly string $locale = 'en',
        public readonly bool $sendMail = false,
        public readonly ?string $telegram_user_id = null,
        public readonly ?UploadedFile $image = null,
        public readonly ?UploadedFile $company_logo = null,
        public readonly mixed $is_client_contact = false, // ID or boolean/string
        public readonly ?string $mobile = null,
        public readonly ?string $title = null,
        public readonly ?string $address = null,
        public readonly ?string $note = null,
        public readonly ?array $custom_fields_data = null,
        public readonly ?int $category_id = null,
        public readonly ?int $sub_category_id = null,
        public readonly ?string $company_name = null,
        public readonly ?string $official_website = null,
        public readonly ?string $gst_number = null,
        public readonly ?string $sales_category = null,
        public readonly ?string $city = null,
        public readonly ?string $state = null,
        public readonly ?string $postal_code = null,
        public readonly ?string $shipping_address = null,
        public readonly ?int $lead_id = null,
        public readonly mixed $client_contact_id = null,
        public readonly ?string $status = null,
        public readonly ?string $image_delete = null,
        public readonly ?string $company_logo_delete = null
    ) {}

    public static function fromRequest(Request $request): static
    {
        return new static(
            name: $request->input('name', ''),
            email: $request->input('email'),
            password: $request->input('password'),
            country_id: $request->input('country'),
            gender: $request->input('gender'),
            locale: $request->input('locale', 'en'),
            sendMail: $request->input('sendMail') === 'yes',
            telegram_user_id: $request->input('telegram_user_id'),
            image: $request->file('image'),
            company_logo: $request->file('company_logo'),
            is_client_contact: $request->input('is_client_contact'),
            mobile: $request->input('mobile'),
            title: $request->input('title'),
            address: $request->input('address'),
            note: $request->input('note'),
            custom_fields_data: $request->input('custom_fields_data'),
            category_id: $request->input('category_id') ? (int)$request->input('category_id') : null,
            sub_category_id: $request->input('sub_category_id') ? (int)$request->input('sub_category_id') : null,
            company_name: $request->input('company_name'),
            official_website: $request->input('website'),
            gst_number: $request->input('gst_number'),
            city: $request->input('city'),
            state: $request->input('state'),
            postal_code: $request->input('postal_code'),
            shipping_address: $request->input('shipping_address'),
            lead_id: $request->input('lead'),
            client_contact_id: $request->input('client_contact_id'),
            status: $request->input('status'),
            image_delete: $request->input('image_delete'),
            company_logo_delete: $request->input('company_logo_delete'),
        );
    }
}
