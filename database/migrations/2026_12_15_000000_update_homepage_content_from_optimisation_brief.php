<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

/**
 * Homepage copy changes from the "Sourcewise website optimisation" brief:
 * new service descriptions (Software Engineering first), the spotlight CTA,
 * and the first real client testimonial in place of the placeholders.
 * Content is still editable afterwards in the admin panel.
 */
return new class extends Migration
{
    public function up(): void
    {
        if (Schema::hasTable('services')) {
            $services = [
                ['Software Engineering', '01', "Developers, testers and DevOps engineers who work in your sprints, your Slack and your codebase. Just like an in-house hire, without the London salary."],
                ['Finance & Accounting', '02', "Bookkeepers and accounts staff who know Xero, QuickBooks and Sage inside out. Month-end on time, every time. Sign-off stays with your accountant."],
                ['Digital Marketing', '03', "Marketers who run your ads, SEO, content and social media every day, and report on what's actually bringing in leads."],
                ['Customer Support', '04', "Support agents who answer emails, tickets and live chats in your brand's voice, inside your own helpdesk, on UK hours."],
                ['Operations & Admin', '05', "Assistants who take inbox, diary, data entry, HR admin and procurement off your plate, so you get your week back."],
                ['Product & Analysis', '06', "Product managers and analysts who turn your goals into clear roadmaps, sharp requirements and reports you can act on."],
            ];

            foreach ($services as [$title, $num, $description]) {
                DB::table('services')->where('title', $title)->update([
                    'num'         => $num,
                    'sort'        => (int) $num,
                    'description' => $description,
                ]);
            }
        }

        if (Schema::hasTable('spotlights')) {
            DB::table('spotlights')->update(['cta' => 'Find Your Professional']);
        }

        if (Schema::hasTable('testimonials')) {
            // hide the "[Client quote ... Awaiting approval.]" placeholders
            DB::table('testimonials')->where('quote', 'like', '[%')->update(['is_active' => 0]);

            $quote = "We partnered with SourceWise Solutions throughout 2025 and into early 2026 to support our technology resourcing requirements in the UK.\n\n"
                ."What particularly impressed us was their ability to understand our business needs, technical requirements and organisational culture, enabling them to identify and introduce high-quality professionals who aligned with our expectations.\n\n"
                ."The team at SourceWise demonstrated an excellent combination of responsiveness, flexibility and commercial understanding. Their proactive communication, attention to detail and commitment to finding the right talent made the entire engagement seamless and efficient.\n\n"
                ."We particularly valued their partnership-led approach and their ability to adapt to our evolving resource requirements while maintaining a strong focus on quality.\n\n"
                ."We would confidently recommend SourceWise Solutions to organisations looking for a reliable, agile and trusted technology resourcing partner in the UK.";

            DB::table('testimonials')->updateOrInsert(
                ['name' => 'Olivier Reyner'],
                ['title' => 'Scene Matrix', 'quote' => $quote, 'sort' => 0, 'is_active' => 1],
            );
        }
    }

    public function down(): void
    {
        if (Schema::hasTable('testimonials')) {
            DB::table('testimonials')->where('name', 'Olivier Reyner')->delete();
            DB::table('testimonials')->where('quote', 'like', '[%')->update(['is_active' => 1]);
        }
    }
};
