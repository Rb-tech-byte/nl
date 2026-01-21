<?php

namespace App\Actions\Employee;

use App\DataTransferObjects\EmployeeDTO;
use App\Models\User;
use App\Models\EmployeeDetails;
use App\Models\Role;
use App\Models\Skill;
use App\Models\EmployeeSkill;
use App\Helper\Files;
use App\Traits\UniversalSearchTrait;
use Illuminate\Support\Facades\DB;

class CreateEmployeeAction
{
    use UniversalSearchTrait;

    public function execute(EmployeeDTO $dto): User
    {
        return DB::transaction(function () use ($dto) {
            $user = new User();
            $user->name = $dto->name;
            $user->email = $dto->email;
            $user->password = bcrypt($dto->password);
            $user->mobile = $dto->mobile;
            $user->country_id = $dto->country_id;
            $user->salutation = $dto->salutation;
            $user->country_phonecode = $dto->country_phonecode;
            $user->gender = $dto->gender;
            $user->locale = $dto->locale;

            if ($dto->login) {
                $user->login = $dto->login;
            }

            $user->email_notifications = $dto->email_notifications ? 1 : 0;

            if ($dto->image) {
                $user->image = Files::uploadLocalOrS3($dto->image, 'avatar', 300);
            }

            if ($dto->telegram_user_id) {
                $user->telegram_user_id = $dto->telegram_user_id;
            }

            $user->save();

            if (!empty($dto->tags)) {
                foreach ($dto->tags as $tag) {
                    // check or store skills
                    // The tag is an array ['value' => 'skill_name'] from json_decode in DTO
                    $skillName = $tag['value'] ?? $tag; 
                    $skillData = Skill::firstOrCreate(['name' => $skillName]);

                    // Store user skills
                    $skill = new EmployeeSkill();
                    $skill->user_id = $user->id;
                    $skill->skill_id = $skillData->id;
                    $skill->save();
                }
            }

            $employee = new EmployeeDetails();
            $employee->user_id = $user->id;
            
            $this->setEmployeeDetails($employee, $dto);
            
            $employee->save();

            // Custom fields
            if ($dto->custom_fields_data) {
                $employee->updateCustomFieldData($dto->custom_fields_data);
            }

            $employeeRole = Role::where('name', 'employee')->first();
            $user->attachRole($employeeRole);

            if ($dto->role_id && $employeeRole->id != $dto->role_id) {
                $otherRole = Role::where('id', $dto->role_id)->first();
                $user->attachRole($otherRole);
            }

            if ($dto->role_id) {
                $user->assignUserRolePermission($dto->role_id);
            }

            $this->logSearchEntry($user->id, $user->name, 'employees.show', 'employee');
            
            return $user;
        });
    }

    private function setEmployeeDetails(EmployeeDetails $employee, EmployeeDTO $dto): void
    {
        $employee->employee_id = $dto->employee_id;
        $employee->address = $dto->address;
        $employee->hourly_rate = $dto->hourly_rate;
        $employee->slack_username = $dto->slack_username;
        $employee->department_id = $dto->department_id;
        $employee->designation_id = $dto->designation_id;
        $employee->company_address_id = $dto->company_address_id;
        $employee->reporting_to = $dto->reporting_to;
        $employee->about_me = $dto->about_me;
        $employee->joining_date = $dto->joining_date;
        $employee->date_of_birth = $dto->date_of_birth;
        $employee->calendar_view = 'task,events,holiday,tickets,leaves,follow_ups';
        $employee->probation_end_date = $dto->probation_end_date;
        $employee->notice_period_start_date = $dto->notice_period_start_date;
        $employee->notice_period_end_date = $dto->notice_period_end_date;
        $employee->marital_status = $dto->marital_status;
        $employee->marriage_anniversary_date = $dto->marriage_anniversary_date;
        $employee->employment_type = $dto->employment_type;
        $employee->internship_end_date = $dto->internship_end_date;
        $employee->contract_end_date = $dto->contract_end_date;
    }
}
