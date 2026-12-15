<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

/**
 * Copies every success story from the current live site (sourcewisesolutions.com)
 * into Admin → Success stories, in the same order. Photos live in public/images/story-*.webp.
 * Existing rows (matched by name) keep their uploaded photo; only text and order are refreshed.
 */
return new class extends Migration
{
    private const STORIES = array (
  0 => 
  array (
    'name' => 'Shivansh Patel',
    'role' => 'Backend Engineer',
    'company' => 'SourceWise',
    'image' => 'story-shivansh.webp',
    'story' => 'Working as a Backend Engineer at SourceWise has been a highly rewarding experience. I’ve had the opportunity to work on challenging and meaningful projects that helped me strengthen my technical skills and grow professionally. The team is very collaborative and supportive, which creates a positive and motivating work environment.

I truly appreciate the clear communication, approachable leadership, and culture of continuous learning within the company. I’ve always felt encouraged to share ideas and contribute beyond my core responsibilities.

I would also like to acknowledge SourceWise for facilitating this opportunity. Their timely communication, regular feedback, and on-time salary processing have contributed greatly to a smooth and motivating experience overall.

I look forward to continuing to learn, grow, and contribute to impactful projects in the future.',
  ),
  1 => 
  array (
    'name' => 'Anurag Chauhan',
    'role' => 'Backend Engineer',
    'company' => 'SourceWise',
    'image' => 'story-anurag.webp',
    'story' => 'My journey with SourceWise Solutions has been truly positive. Through them, I got an opportunity to work with a leading UK-based company. It’s been more than a year now, and I’ve consistently received timely payments and strong professional support. What stands out most is their communication—regular feedback sessions and updates that keep us aligned with both employee and client expectations. SourceWise truly bridges the gap between professionals and global opportunities with reliability and care.',
  ),
  2 => 
  array (
    'name' => 'Vijay',
    'role' => 'Quality Assurance',
    'company' => 'SourceWise',
    'image' => 'story-vijay.webp',
    'story' => 'Joining SourceWise Tech Solutions Pvt. Ltd. has truly been one of the best decisions of my career. The work culture here is inspiring, flexible, and growth-focused. Our HR, Manish Gupta, is not just an HR professional but a genuinely approachable, supportive, and friendly person who always makes sure every team member feels valued.

The company’s structure and environment strongly encourage personal and professional development, making every day a rewarding learning experience. I’m really proud to be part of such a dynamic and people-oriented organization that values innovation, teamwork, and integrity.',
  ),
  3 => 
  array (
    'name' => 'Manonmani Annamalai',
    'role' => 'Quality Assurance',
    'company' => 'SourceWise',
    'image' => 'story-manonmani.webp',
    'story' => 'Working as a QA engineer from home has been a great opportunity. The work environment is supportive, and I feel encouraged to share ideas and improve quality every day. I’m proud to contribute to delivering quality products and continuous improvement.',
  ),
  4 => 
  array (
    'name' => 'Amritha Ravikumar',
    'role' => 'Quality Assurance',
    'company' => 'SourceWise',
    'image' => 'story-amritha.webp',
    'story' => 'Working with this team has been an incredible experience. The support from everyone makes it a great place to grow and learn every day.',
  ),
  5 => 
  array (
    'name' => 'Ann Tressa Jon',
    'role' => 'Service Team',
    'company' => 'SourceWise',
    'image' => 'story-ann.webp',
    'story' => 'Hi, I\'m Ann. I\'ve been working with SourceWise for around a year, and I\'ve found the team to be super supportive and approachable. I appreciate the timely payments and the great work-life balance they offer, making for a really positive work environment.',
  ),
  6 => 
  array (
    'name' => 'Angela Raju',
    'role' => 'Service Team',
    'company' => 'SourceWise',
    'image' => 'story-angela.webp',
    'story' => 'SourceWise is more than just a workplace – it’s a community that inspires and supports you at every step. The environment here is collaborative and motivating, where every idea is valued and every effort is recognised. The culture here fuels both personal and professional  growth, making every challenge an opportunity and every achievement a shared celebration.',
  ),
  7 => 
  array (
    'name' => 'Kavya AnilJoseph',
    'role' => 'Service Team',
    'company' => 'SourceWise',
    'image' => 'story-kavya.webp',
    'story' => 'SourceWise is a company that genuinely believes in its people. The culture here is supportive, reliable, and empowering, allowing employees like me to continuously learn, grow, and unlock new potential. Every day feels like a step toward something bigger.',
  ),
  8 => 
  array (
    'name' => 'Ragini Mishra',
    'role' => 'Service Team',
    'company' => 'SourceWise',
    'image' => 'story-ragini_mishra.webp',
    'story' => 'i am having such a great experience with SourceWise. From the start of my journey ,everything is handled with so much care and professionalism. The team is friendly, approachable, and always ready to help with a smile. What really stood out to me is the personal touch-they truly listen and make sure I am comfortable at every step. It feels less like dealing with a company and more like being taken care of by friends and family. I’m really grateful and would happily recommend them to anyone!❤️',
  ),
  9 => 
  array (
    'name' => 'Swedha',
    'role' => 'Service Team',
    'company' => 'SourceWise',
    'image' => 'story-swedha.webp',
    'story' => 'Thanks to SourceWise, I’ve had the chance to work with meaningful clients while enjoying the flexibility of remote work. It has empowered me to grow professionally without compromising my personal well-being—helping me achieve the balance I always aspired to',
  ),
);

    public function up(): void
    {
        if (! Schema::hasTable("success_stories")) {
            return;
        }

        foreach (self::STORIES as $i => $s) {
            $row = ["role" => $s["role"], "company" => $s["company"], "story" => $s["story"], "sort" => $i + 1, "is_active" => 1];
            $existing = DB::table("success_stories")->where("name", $s["name"])->first();

            if ($existing) {
                if (! $existing->image) {
                    $row["image"] = $s["image"];
                }
                DB::table("success_stories")->where("id", $existing->id)->update($row);
            } else {
                DB::table("success_stories")->insert($row + ["name" => $s["name"], "image" => $s["image"]]);
            }
        }
    }

    public function down(): void
    {
        if (Schema::hasTable("success_stories")) {
            DB::table("success_stories")
                ->whereIn("name", array_column(array_slice(self::STORIES, 2), "name"))
                ->delete();
        }
    }
};
