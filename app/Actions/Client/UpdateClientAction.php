<?php

namespace App\Actions\Client;

use App\Models\User;
use App\Models\ClientContact;
use App\Helper\Files;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Http\UploadedFile;

class UpdateClientAction
{
    /**
     * Update client.
     *
     * @param User $user
     * @param ClientDTO $dto
     * @return User
     */
    public function execute(User $user, \App\DataTransferObjects\ClientDTO $dto): User
    {
        $userImagePath = null;
        if ($dto->image) {
            $userImagePath = Files::uploadLocalOrS3($dto->image, 'avatar', 300);
        }

        $companyLogoPath = null;
        if ($dto->company_logo) {
            $companyLogoPath = Files::uploadLocalOrS3($dto->company_logo, 'client-logo', 300);
        }

        try {
            DB::beginTransaction();

            $oldUserImage = $user->image;
            $oldCompanyLogo = $user->clientDetails ? $user->clientDetails->company_logo : null;

            // Prepare User Data
            $userData = [
                'name' => $dto->name,
                // 'email' => $dto->email, // Email update might need verification or checks, keeping it safe
                'gender' => $dto->gender,
                'locale' => $dto->locale,
                'email_notifications' => ($dto->sendMail ? 1 : 0),
                'telegram_user_id' => $dto->telegram_user_id,
                 'country_id' => $dto->country_id
            ];
            
            if (!empty($dto->password)) {
                $userData['password'] = Hash::make($dto->password);
            }

            if (!empty($dto->status) && $dto->status != $user->status) {
                $clientIds = ClientContact::where('user_id', $user->id)->pluck('client_id');
                User::withoutGlobalScope(\App\Scopes\ActiveScope::class)
                    ->whereIn('id', $clientIds)
                    ->update(['status' => $dto->status]);
                 $userData['status'] = $dto->status;
            }

            if ($dto->image_delete == 'yes') {
                $userData['image'] = null;
            } elseif ($dto->image) {
                $userData['image'] = $userImagePath;
            }

            // Update User
            $user->update($userData);

            // Update Link to Client Contact if applicable
            if ($dto->is_client_contact && $dto->client_contact_id) {
                 $clientContact = ClientContact::findOrFail($dto->client_contact_id);
                 $clientContact->user_id = $dto->is_client_contact;
                 $clientContact->contact_name = $dto->name;
                 $clientContact->phone = $dto->mobile ?? null;
                 $clientContact->email = $dto->email;
                 $clientContact->title = $dto->title ?? null;
                 $clientContact->address = $dto->address ?? null;
                 $clientContact->forceFill(['last_updated_by' => user()->id]);
                 $clientContact->save();
            }

            // Client Details
            $clientDetailsData = [
                'category_id' => $dto->category_id,
                'sub_category_id' => $dto->sub_category_id,
                'note' => $dto->note ? trim_editor($dto->note) : '',
                'locale' => $dto->locale,
                'company_name' => $dto->company_name,
                'website' => $dto->official_website,
                'address' => $dto->address,
                'city' => $dto->city,
                'state' => $dto->state,
                'postal_code' => $dto->postal_code,
                'gst_number' => $dto->gst_number,
                'shipping_address' => $dto->shipping_address,
            ];
            
            if ($dto->company_logo_delete == 'yes') {
                 $clientDetailsData['company_logo'] = null;
            } elseif ($dto->company_logo) {
                $clientDetailsData['company_logo'] = $companyLogoPath;
            }

            if ($user->clientDetails) {
                 $user->clientDetails->update($clientDetailsData);
            } else {
                 $user->clientDetails()->create($clientDetailsData);
            }

            // Custom Fields
            if (!empty($dto->custom_fields_data) && $user->clientDetails) {
                $user->clientDetails->updateCustomFieldData($dto->custom_fields_data);
            }
            
            DB::commit();

            // Success: Clean up old files
            if (($dto->image_delete == 'yes' || $dto->image) && $oldUserImage) {
                 Files::deleteFile($oldUserImage, 'avatar');
            }
            if (($dto->company_logo_delete == 'yes' || $dto->company_logo) && $oldCompanyLogo) {
                 Files::deleteFile($oldCompanyLogo, 'client-logo');
            }

            return $user;

        } catch (\Exception $e) {
            DB::rollBack();
            // Failure: Clean up newly uploaded files
            if ($userImagePath) Files::deleteFile($userImagePath, 'avatar');
            if ($companyLogoPath) Files::deleteFile($companyLogoPath, 'client-logo');
            throw $e;
        }
    }
}
