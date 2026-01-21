<?php

namespace App\Actions\Employee;

use App\DataTransferObjects\EmployeeDTO;
use App\Models\User;
use App\Models\EmployeeDetails;
use App\Models\Role;
use App\Models\RoleUser;
use App\Models\Skill;
use App\Models\Session;
use App\Models\EmployeeSkill;
use App\Helper\Files;
use App\Traits\UniversalSearchTrait;
use Illuminate\Support\Facades\DB;

class UpdateEmployeeAction
{
    use UniversalSearchTrait;

    public function execute(User $user, EmployeeDTO $dto): User
    {
        $userImagePath = null;
        if ($dto->image) {
            $userImagePath = Files::uploadLocalOrS3($dto->image, 'avatar', 300);
        }

        try {
            DB::beginTransaction();
            
            $oldUserImage = $user->image;

            $user->name = $dto->name;
            $user->email = $dto->email;

            if ($dto->password) {
                $user->password = bcrypt($dto->password);
            }

            $user->mobile = $dto->mobile;
            $user->country_id = $dto->country_id;
            $user->salutation = $dto->salutation;
            $user->country_phonecode = $dto->country_phonecode;
            $user->gender = $dto->gender;
            $user->locale = $dto->locale;

            if ($dto->status) {
                if ($dto->last_date && $dto->status == 'deactive') {
                    $user->status = 'deactive';
                } else {
                    $user->status = 'active';
                }
            }

            if (auth()->id() != $user->getKey() && $dto->login) {
                 $user->forceFill(['login' => $dto->login]);
            }
            
            $user->email_notifications = $dto->email_notifications ? 1 : 0;

             if ($dto->image_delete == 'yes') {
                $user->image = null;
            } elseif ($dto->image) {
                $user->image = $userImagePath;
            }

            if ($dto->telegram_user_id) {
                $user->telegram_user_id = $dto->telegram_user_id;
            }

            $user->save();
            
            cache()->forget('user_is_active_' . $user->getKey());

            // Role Update
            if ($dto->role_id) {
                $employeeRole = Role::where('name', 'employee')->first();
                
                RoleUser::where('user_id', $user->getKey())->delete();
                $user->roles()->attach($employeeRole->id);

                if ($employeeRole->id != $dto->role_id) {
                     $user->roles()->attach($dto->role_id);
                }
                
                $user->assignUserRolePermission($dto->role_id);
                
                Session::where('user_id', $user->getKey())->where('user_id', '<>', auth()->id())->delete();
            }

             // Tags
             if (!empty($dto->tags)) {
                EmployeeSkill::where('user_id', $user->getKey())->delete();

                foreach ($dto->tags as $tag) {
                    $skillName = $tag['value'] ?? $tag; 
                    $skillData = Skill::firstOrCreate(['name' => $skillName]);
                    
                    $skill = new EmployeeSkill();
                    $skill->user_id = $user->getKey();
                    $skill->skill_id = $skillData->id;
                    $skill->save();
                }
            }

            $employee = EmployeeDetails::where('user_id', '=', $user->getKey())->first();
            if (empty($employee)) {
                $employee = new EmployeeDetails();
                $employee->user_id = $user->getKey();
            }

            $this->setEmployeeDetails($employee, $dto);
            $employee->last_date = $dto->last_date;

            $employee->save();

            if ($dto->custom_fields_data) {
                $employee->updateCustomFieldData($dto->custom_fields_data);
            }

            // Update session if self update
            if (auth()->id() == $user->getKey()) {
                session(['user' => $user]);
            }
            
            DB::commit();

            // Success: Clean up old file
            if (($dto->image_delete == 'yes' || $dto->image) && $oldUserImage) {
                 Files::deleteFile($oldUserImage, 'avatar');
            }

            return $user;

        } catch (\Exception $e) {
            DB::rollBack();
            if ($userImagePath) Files::deleteFile($userImagePath, 'avatar');
            throw $e;
        }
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
