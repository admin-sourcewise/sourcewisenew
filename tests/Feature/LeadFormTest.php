<?php

namespace Tests\Feature;

use App\Models\Lead;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Mail;
use Tests\TestCase;

class LeadFormTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();

        // The settings table has no migration, so use the defaults from config/settings.php.
        Cache::forever('site_settings', []);
        Mail::fake();
    }

    /** @return array<string, string> */
    private function enquiry(): array
    {
        return [
            'name' => 'Jane Smith',
            'email' => 'jane@example.com',
            'phone' => '07700 900123',
            'role' => 'Finance & Accounting',
            'team_size' => '1',
        ];
    }

    public function test_an_enquiry_leads_to_the_thank_you_page(): void
    {
        $this->post(route('lead.store'), $this->enquiry())->assertRedirect(route('lead.thanks'));

        $this->assertSame(1, Lead::count());

        $this->get(route('lead.thanks'))
            ->assertOk()
            ->assertSee('Thank You! Your Enquiry Has Been Received.')
            ->assertSee('Our team will review your requirements')
            ->assertSee('Connect with Us on WhatsApp')
            ->assertSee('https://wa.me/447897280047', false)
            ->assertSee('noindex', false)
            ->assertDontSee('20-minute');
    }

    public function test_phone_is_required(): void
    {
        $this->post(route('lead.store'), ['phone' => ''] + $this->enquiry())
            ->assertRedirect(route('home').'#get-started')
            ->assertSessionHasErrors(['phone' => 'Please enter your phone number.']);

        $this->assertSame(0, Lead::count());
    }

    public function test_thank_you_page_without_an_enquiry_goes_to_the_form(): void
    {
        $this->get(route('lead.thanks'))->assertRedirect(route('home').'#get-started');
    }
}
