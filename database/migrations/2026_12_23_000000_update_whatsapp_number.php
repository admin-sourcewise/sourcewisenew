<?php

use App\Models\Setting;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\Schema;

/**
 * New WhatsApp number. Saved through the model so the settings cache is cleared.
 * Still editable afterwards in Admin → Settings.
 */
return new class extends Migration
{
    public function up(): void
    {
        if (Schema::hasTable('settings')) {
            Setting::updateOrCreate(['key' => 'whatsapp'], ['value' => '+44 7897 280047']);
        }
    }

    public function down(): void
    {
        if (Schema::hasTable('settings')) {
            Setting::updateOrCreate(['key' => 'whatsapp'], ['value' => '+44 20 8952 8810']);
        }
    }
};
