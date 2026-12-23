@extends('layouts.app')

@section('title', 'Thank you | ' . setting('site_name'))
@section('noindex', '1')

@section('content')

<section style="background:#0B1320; min-height:70vh; padding:150px 20px 90px; display:flex; align-items:center; justify-content:center">
    {{-- data-lead-sent: js/site.js reports the completed enquiry to Google Analytics --}}
    <div class="up" data-lead-sent style="width:100%; max-width:520px; background:#F6F3EC; color:#0B1320; border-radius:26px; padding:34px; border:1px solid rgba(242,113,28,0.45); display:flex; flex-direction:column; gap:16px; overflow-wrap:anywhere">
        <div style="width:54px; height:54px; border-radius:50%; border:1.5px solid #F2711C; display:flex; align-items:center; justify-content:center">
            <svg width="24" height="24" viewBox="0 0 24 24" aria-hidden="true"><path d="M5 12.5l4.5 4.5L19 7.5" fill="none" stroke="#C4520A" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"/></svg>
        </div>
        <h1 class="font-display" style="font-weight:700; font-size:28px; margin:0; letter-spacing:-0.02em">Thank You! Your Enquiry Has Been Received.</h1>
        <p style="margin:0; font-size:15.5px; color:#4A5466; line-height:1.6">Thank you for considering Sourcewise. Our team will review your requirements and get in touch shortly to understand your hiring needs and discuss how we can support your business.</p>
        @if (setting('whatsapp'))
            <p style="margin:0; font-size:15.5px; font-weight:600; line-height:1.6">Would you prefer to speak with us directly?</p>
            <a href="{{ site_whatsapp() }}" target="_blank" rel="noopener" style="text-align:center; color:#0B1320; text-decoration:none; font-weight:600; border-radius:999px; padding:15px; border:1px solid #D9D4CA; min-height:50px">Connect with Us on WhatsApp</a>
        @endif
    </div>
</section>

@include('partials.footer')

@endsection
