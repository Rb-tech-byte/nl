<?php

namespace App\DataTransferObjects;

use Illuminate\Http\Request;
use Illuminate\Http\UploadedFile;

class EmployeeDTO extends BaseDTO
{
    public function __construct(
        public readonly string $name,
        public readonly string $email,
        public readonly ?string $password,
        public readonly ?string $mobile,
        public readonly ?int $country_id,
        public readonly ?string $salutation,
        public readonly ?string $country_phonecode,
        public readonly ?string $gender,
        public readonly ?string $locale,
        public readonly ?string $login,
        public readonly bool $email_notifications,
        public readonly ?UploadedFile $image,
        public readonly bool $image_delete,
        public readonly ?string $telegram_user_id,
        public readonly array $tags,
        public readonly ?int $role_id,
        public readonly ?string $status,
        public readonly ?string $last_date,
        // Details
        public readonly ?string $employee_id,
        public readonly ?string $address,
        public readonly ?float $hourly_rate,
        public readonly ?string $slack_username,
        public readonly ?int $department_id,
        public readonly ?int $designation_id,
        public readonly ?int $company_address_id,
        public readonly ?int $reporting_to,
        public readonly ?string $about_me,
        public readonly ?string $joining_date,
        public readonly ?string $date_of_birth,
        public readonly ?string $probation_end_date,
        public readonly ?string $notice_period_start_date,
        public readonly ?string $notice_period_end_date,
        public readonly ?string $marital_status,
        public readonly ?string $marriage_anniversary_date,
        public readonly ?string $employment_type,
        public readonly ?string $internship_end_date,
        public readonly ?string $contract_end_date,
        public readonly ?array $custom_fields_data,
        public readonly bool $add_more
    ) {}

    public static function fromRequest(Request $request): self
    {
        $tags = json_decode($request->tags, true);
        
        return new self(
            name: $request->name,
            email: $request->email,
            password: $request->password,
            mobile: $request->mobile,
            country_id: $request->country ? (int)$request->country : null,
            salutation: $request->salutation,
            country_phonecode: $request->country_phonecode,
            gender: $request->gender,
            locale: $request->input('locale'),
            login: $request->login,
            email_notifications: $request->has('email_notifications') && $request->email_notifications ? true : false,
            image: $request->file('image'),
            image_delete: $request->image_delete == 'yes',
            telegram_user_id: $request->telegram_user_id,
            tags: is_array($tags) ? $tags : [],
            role_id: $request->role ? (int)$request->role : null,
            status: $request->status,
            last_date: $request->last_date ? companyToYmd($request->last_date) : null,
            // Details
            employee_id: $request->employee_id,
            address: $request->address,
            hourly_rate: $request->hourly_rate ? (float)$request->hourly_rate : null,
            slack_username: $request->slack_username,
            department_id: $request->department ? (int)$request->department : null,
            designation_id: $request->designation ? (int)$request->designation : null,
            company_address_id: $request->company_address ? (int)$request->company_address : null,
            reporting_to: $request->reporting_to ? (int)$request->reporting_to : null,
            about_me: $request->about_me,
            joining_date: $request->joining_date ? companyToYmd($request->joining_date) : null,
            date_of_birth: $request->date_of_birth ? companyToYmd($request->date_of_birth) : null,
            probation_end_date: $request->probation_end_date ? companyToYmd($request->probation_end_date) : null,
            notice_period_start_date: $request->notice_period_start_date ? companyToYmd($request->notice_period_start_date) : null,
            notice_period_end_date: $request->notice_period_end_date ? companyToYmd($request->notice_period_end_date) : null,
            marital_status: $request->marital_status,
            marriage_anniversary_date: $request->marriage_anniversary_date ? companyToYmd($request->marriage_anniversary_date) : null,
            employment_type: $request->employment_type,
            internship_end_date: $request->internship_end_date ? companyToYmd($request->internship_end_date) : null,
            contract_end_date: $request->contract_end_date ? companyToYmd($request->contract_end_date) : null,
            custom_fields_data: $request->custom_fields_data,
            add_more: $request->add_more == 'true'
        );
    }
}
