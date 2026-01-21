<?php

namespace App\Actions\Client;

use App\Models\User;
use App\Models\Role;
use App\Models\ClientContact;
use App\Models\ClientNote;
use App\Models\Lead;
use App\Helper\Files;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Http\UploadedFile;

class CreateClientAction
{
    /**
     * Create a new client.
     *
     * @param ClientDTO $dto
     * @return User
     */
    public function execute(\App\DataTransferObjects\ClientDTO $dto): User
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

            // Prepare User Data
            $userData = [
                'name' => $dto->name,
                'email' => $dto->email,
                'password' => Hash::make($dto->password), // Assuming password is provided
                'country_id' => $dto->country_id,
                'gender' => $dto->gender,
                'locale' => $dto->locale,
                'email_notifications' => $dto->is_client_contact ? 1 : ($dto->sendMail ? 1 : 0),
                'telegram_user_id' => $dto->telegram_user_id,
            ];

            if ($userImagePath) {
                $userData['image'] = $userImagePath;
            }

            // Create User
            $user = User::create($userData);

            // Prepare Client Details Data
            $clientData = [
                'company_name' => $dto->company_name,
                'website' => $dto->official_website,
                'address' => $dto->address,
                'city' => $dto->city,
                'state' => $dto->state,
                'postal_code' => $dto->postal_code,
                'note' => $dto->note ? trim_editor($dto->note) : null,
                // Add other mappings as necessary from DTO to model columns
                'category_id' => $dto->category_id,
                'sub_category_id' => $dto->sub_category_id,
                'gst_number' => $dto->gst_number,
                'shipping_address' => $dto->shipping_address,
            ];
            
            if ($companyLogoPath) {
                $clientData['company_logo'] = $companyLogoPath;
            }
            
            // Create Client Details
            $client = $user->clientDetails()->create($clientData);

            // Handle Client Contact Linking
            if ($dto->is_client_contact) {
                $this->createClientContact($user, $dto, $dto->is_client_contact);
            }

            // Handle Note (using local relationship method if defined in action, or inline)
            // The previous action code had createClientNote.
            if (!empty($dto->note)) {
                $this->createClientNote($user, $dto->note);
            }

            // Custom Fields
            if (!empty($dto->custom_fields_data)) {
                $client->updateCustomFieldData($dto->custom_fields_data);
            }

            // Assign Role
            $role = Role::where('name', 'client')->select('id')->first();
            if ($role) {
                $user->attachRole($role->id);
                $user->assignUserRolePermission($role->id);
            }

            // Lead Conversion
            if (!empty($dto->lead_id)) {
                $this->convertLead($user, $dto->lead_id);
            }

            DB::commit();
            return $user;

        } catch (\Exception $e) {
            DB::rollBack();
            if ($userImagePath) Files::deleteFile($userImagePath, 'avatar');
            if ($companyLogoPath) Files::deleteFile($companyLogoPath, 'client-logo');
            throw $e;
        }
    }

    private function createClientContact(User $user, \App\DataTransferObjects\ClientDTO $dto, $isClientContactValue): void
    {
        $clientContact = new ClientContact();
        $clientContact->user_id = $isClientContactValue;
        $clientContact->contact_name = $dto->name;
        $clientContact->phone = $dto->mobile ?? null;
        $clientContact->email = $dto->email;
        $clientContact->title = $dto->title ?? null;
        $clientContact->address = $dto->address ?? null;
        $clientContact->forceFill([
            'added_by' => user()->id,
            'last_updated_by' => user()->id
        ]);
        $clientContact->client_id = $user->id;
        $clientContact->save();

        $user->is_client_contact = $clientContact->id;
        $user->save();
    }

    private function createClientNote(User $user, string $noteContent): void
    {
        $note = trim_editor($noteContent);
        if ($note != '') {
             $clientNote = new ClientNote();
             $clientNote->title = 'Note';
             $clientNote->client_id = $user->id;
             $clientNote->details = $note;
             $clientNote->save();
        }
    }

    private function convertLead(User $user, $leadId): void
    {
        $lead = Lead::find($leadId);
        if ($lead) {
            $lead->client_id = $user->id;
            $lead->save();
        }
    }
}
