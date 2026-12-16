<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

/**
 * Second real client testimonial (Easync), shown before Scene Matrix.
 * Still editable afterwards in Admin → Testimonials.
 */
return new class extends Migration
{
    public function up(): void
    {
        if (! Schema::hasTable('testimonials')) {
            return;
        }

        DB::table('testimonials')->updateOrInsert(
            ['name' => 'Shubham Teotia'],
            [
                'title'     => 'Founder, Easync',
                'quote'     => 'SourceWise Solutions has been an outstanding resourcing partner for EZNC Books. Their ability to understand our business needs, deliver high-quality talent and provide exceptional ongoing support has made them a valuable extension of our team. Their professionalism, transparency and commitment to our success make them a partner we would highly recommend.',
                'sort'      => 1,
                'is_active' => 1,
            ],
        );

        DB::table('testimonials')->where('name', 'Olivier Reyner')->update(['sort' => 2]);
    }

    public function down(): void
    {
        if (Schema::hasTable('testimonials')) {
            DB::table('testimonials')->where('name', 'Shubham Teotia')->delete();
            DB::table('testimonials')->where('name', 'Olivier Reyner')->update(['sort' => 0]);
        }
    }
};
