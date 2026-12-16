@extends('layouts.app')

{{-- Page title and description come from Admin > Settings > Search engines --}}

@push('styles')
<style>
    /* tabs */
    .tab{font:inherit;font-size:14px;font-weight:600;min-height:44px;padding:0 18px;border-radius:999px;cursor:pointer;border:1px solid #D9D4CA;background:transparent;color:#2B3444;transition:all .3s;display:inline-flex;align-items:center;gap:8px}
    .tab.on{background:#0B1320;border-color:#0B1320;color:#F6F3EC}
    .tab-spot.on{color:#FF9A3C}
    .seg{font:inherit;font-size:15px;font-weight:600;min-height:48px;padding:0 26px;border-radius:999px;cursor:pointer;border:0;background:transparent;color:#2B3444;transition:all .35s}
    .seg.on{background:#0B1320;color:#F6F3EC;box-shadow:0 10px 24px -12px rgba(11,19,32,.6)}
    [hidden]{display:none !important}

    /* faq */
    .faq-item{border-bottom:1px solid #D9D4CA}
    .faq-item summary{list-style:none;cursor:pointer;font-size:18px;font-weight:500;padding:26px 0;display:flex;justify-content:space-between;align-items:center;gap:16px;min-height:44px}
    .faq-item summary::-webkit-details-marker{display:none}
    .faq-item .ico{flex:0 0 34px;height:34px;border-radius:50%;border:1px solid #F2711C;color:#C4520A;display:flex;align-items:center;justify-content:center;font-size:18px}
    .faq-item .ico::before{content:"+"}
    .faq-item[open] .ico::before{content:"–"}
    .faq-item p{margin:0;padding:0 48px 26px 0;color:#4A5466;line-height:1.7}

    /* comparison table */
    .cmp{width:100%;border-collapse:separate;border-spacing:0;font-size:14.5px;min-width:560px}
    .cmp th,.cmp td{text-align:left;padding:18px 16px;border-bottom:1px solid #E7E3DA}
    .cmp thead th{font-weight:600;border-bottom:1px solid #D9D4CA}
    .cmp tbody th{font-weight:600}
    .cmp td{color:#4A5466}
    .cmp .us{background:#0B1320;color:#F6F3EC;padding:18px;border-bottom:1px solid rgba(246,243,236,.1)}
    .cmp .us.ok{color:#F2711C}
    .cmp thead .us{border-radius:18px 18px 0 0;font-family:var(--display);font-weight:600;font-size:19px;padding:22px 18px;color:#F6F3EC}
    .cmp tbody tr:last-child .us{border-radius:0 0 18px 18px;border-bottom:0}
    .cmp tbody tr:last-child th,.cmp tbody tr:last-child td:not(.us){border-bottom:0}

    /* client stories: heading + quote cards side by side in one row on desktop */
    .quotes-row{display:grid;grid-template-columns:minmax(0,.9fr) repeat(2,minmax(0,1fr));gap:24px;align-items:start}
    .quotes-head{padding-top:12px}
    @media (max-width:1100px){
        .quotes-row{grid-template-columns:repeat(2,minmax(0,1fr))}
        .quotes-head{grid-column:1 / -1;max-width:720px;margin-bottom:24px}
    }
    @media (max-width:760px){
        .quotes-row{grid-template-columns:1fr}
        .quotes-head h2{font-size:36px !important}
    }

    /* success stories slider */
    .story-slider{position:relative}
    .story-track{display:flex;gap:28px;overflow-x:auto;scroll-snap-type:x mandatory;scroll-behavior:smooth;scrollbar-width:none;-webkit-overflow-scrolling:touch;padding:4px 2px 30px}
    .story-track::-webkit-scrollbar{display:none}
    .story-track > .story{flex:0 0 calc((100% - 28px) / 2);scroll-snap-align:start;min-width:0}
    @media (max-width:900px){.story-track > .story{flex-basis:100%}}
    .story-nav{display:flex;justify-content:center;align-items:center;gap:18px;margin-top:8px}
    .story-arrow{width:46px;height:46px;border-radius:50%;border:1px solid #F3D9C4;background:#FFFFFF;color:#C4520A;font-size:18px;cursor:pointer;display:flex;align-items:center;justify-content:center;transition:all .25s}
    .story-arrow:hover{background:#F2711C;border-color:#F2711C;color:#FFFFFF}
    .story-dots{display:flex;gap:8px}
    .story-dots button{width:10px;height:10px;border-radius:999px;border:0;padding:0;background:#F3D9C4;cursor:pointer;transition:all .3s}
    .story-dots button.on{width:28px;background:#F2711C}

    /* spotlight image fills the panel height on desktop */
    .spot-img{min-height:360px}

    @media (max-width:900px){
        /* sections with .pad-m already get side padding on mobile; stop their inner wrappers doubling it,
           so every section lines up at the same 22px edge */
        .pad-m .in,.pad-m > div{padding-left:0 !important;padding-right:0 !important}

        /* tab rows: one horizontally scrollable line instead of a tall stacked column */
        .tab-row{flex-wrap:nowrap !important;justify-content:flex-start !important;overflow-x:auto;-webkit-overflow-scrolling:touch;scrollbar-width:none;margin-left:-22px !important;margin-right:-22px !important;padding:2px 22px 6px}
        .tab-row::-webkit-scrollbar{display:none}
        .tab-row .tab{flex:0 0 auto;white-space:nowrap}

        /* role directory: compact wrapped department chips (no sideways scroll) */
        #dept-tabs{flex-wrap:wrap !important;justify-content:center !important;overflow:visible;margin:0 0 24px !important;padding:0;gap:6px !important}
        #dept-tabs .tab{font-size:13px;min-height:38px;padding:0 12px;gap:6px}

        /* role pills: 2-column grid of small buttons, first 8 only until "Show all" */
        #role-pills{display:grid !important;grid-template-columns:1fr 1fr;gap:8px !important}
        #role-pills .pill{padding:9px 12px !important;font-size:13.5px !important;min-height:42px !important;border-radius:14px !important;justify-content:space-between;line-height:1.25}
        #role-pills .pill[hidden]{display:none !important}
        #role-pills.collapsed .pill.extra{display:none !important}
        #roles-more:not([hidden]){display:inline-flex !important}

        /* calculator */
        .calc-wrap{gap:36px !important}
        .spot-img{min-height:240px}

        /* hero trust strip: facts wrap onto lines, marquee sits below without the divider */
        .trust-facts{flex:1 1 100% !important;gap:10px 20px !important}
        .trust-mq{flex:1 1 100% !important;border-left:0 !important;padding-left:0 !important;border-top:1px solid rgba(246,243,236,0.12);padding-top:16px;margin-top:-22px}
    }

    /* safety net: nothing on the homepage may push the page sideways on small phones */
    body{overflow-x:clip}

    /* blog cards (same look as /blog, without loading the whole blog.css) */
    .sr{position:absolute;width:1px;height:1px;overflow:hidden;clip:rect(0 0 0 0);white-space:nowrap}
    .meta{display:flex;flex-wrap:wrap;align-items:center;gap:8px;font-size:13px;color:#6B7485}
    .meta .cat{font-weight:600;color:var(--orange-dk);text-decoration:none;background:#FCEFE6;padding:4px 10px;border-radius:999px}
    .meta .cat:hover{background:var(--navy);color:var(--cream)}

    @media (max-width:600px){
        .pad-card{padding:26px 22px !important}
        .pad-spot{padding:32px 22px !important}
        #calc{padding:26px 20px !important}
        #calc #c-salary-big{font-size:28px !important}
        .calc-cta{width:100%}

        /* success story cards: smaller photo so the name has room, tighter padding */
        .story{padding:24px 20px !important;gap:20px !important}
        .story figcaption{gap:16px !important;align-items:center !important}
        .story .story-photo{width:84px !important;height:100px !important;font-size:30px !important}
        .story .story-quote{padding-left:26px !important}
        .story strong.font-display{font-size:20px !important}

        /* client testimonial cards */
        .quote-card{padding:28px 22px !important}
    }
</style>
@endpush

@section('content')

@php
    $eyebrow = 'display:inline-flex; align-items:center; gap:12px; font-size:12.5px; font-weight:600; letter-spacing:0.18em; text-transform:uppercase; color:#C4520A; margin-bottom:20px';
    $h2 = "font-weight:800; line-height:1.04; letter-spacing:-0.035em; margin:0";
@endphp

{{-- ============ HERO ============ --}}
<section id="top" style="position:relative; background:#0B1320; color:#F6F3EC; overflow:hidden">
    <img class="kb" src="{{ setting_image('img_hero') }}" alt="" aria-hidden="true" style="position:absolute; inset:0; width:100%; height:100%; object-fit:cover; opacity:0.42">
    <div aria-hidden="true" style="position:absolute; inset:0; background:linear-gradient(90deg, rgba(11,19,32,0.97) 0%, rgba(11,19,32,0.88) 45%, rgba(11,19,32,0.55) 100%)"></div>

    <div style="position:relative; z-index:2; max-width:1240px; margin:0 auto; padding:170px 28px 104px; display:flex; flex-wrap:wrap; gap:64px; align-items:center">
        <div style="flex:1 1 560px; min-width:0">
            <div class="up" style="display:inline-flex; align-items:center; gap:12px; font-size:12.5px; font-weight:600; letter-spacing:0.18em; text-transform:uppercase; color:#F2711C">
                <span style="width:36px; height:1px; background:#F2711C"></span>UK-Focused Staffing · India-Based Talent
            </div>
            <h1 class="up d1 h1 font-display" style="font-weight:800; font-size:76px; line-height:1.0; letter-spacing:-0.035em; margin:26px 0">
                Dedicated Offshore Staffing for <em style="color:#F2711C">UK Businesses</em>
            </h1>
            <p class="up d2" style="font-size:19px; line-height:1.65; color:#C9CFD9; margin:0 0 36px; max-width:580px">
                Build your team with dedicated offshore professionals who work exclusively for your business, integrate with your processes and operate on UK hours. You choose the talent. We take care of the rest.
            </p>
            <div class="up d3" style="display:flex; gap:14px; flex-wrap:wrap; margin-bottom:56px">
                <a class="btn" href="#get-started" style="background:#F2711C; color:#0B1320; text-decoration:none; padding:17px 30px; border-radius:999px; font-weight:600; font-size:16px; min-height:54px; display:inline-flex; align-items:center; gap:10px">Find your professional <span aria-hidden="true">→</span></a>
                <a class="ghost" href="#services" style="color:#F6F3EC; text-decoration:none; padding:17px 30px; border-radius:999px; font-weight:600; font-size:16px; min-height:54px; display:inline-flex; align-items:center; border:1px solid rgba(246,243,236,0.35)">Explore services</a>
            </div>
            @php $heroStats = [['6+', 'departments covered'], ['UK hours', 'live overlap, every day'], ['30 days', 'free replacement'], ['£0', 'placement or setup fee']]; @endphp
            <div class="up d4" style="display:grid; grid-template-columns:repeat(auto-fit, minmax(min(100%, 130px), 1fr)); border-top:1px solid rgba(246,243,236,0.16); max-width:640px">
                @foreach ($heroStats as [$v, $l])
                    <div style="padding:22px {{ $loop->last ? '0' : '18px' }} 0 0">
                        <div class="font-display" style="font-size:32px; color:#F6F3EC; font-weight:700">{{ $v }}</div>
                        <div style="font-size:13px; color:#A7B0BF; margin-top:4px">{{ $l }}</div>
                    </div>
                @endforeach
            </div>
        </div>

        {{-- LEAD FORM --}}
        <div id="get-started" class="up d2" style="flex:1 1 400px; min-width:0; max-width:470px; scroll-margin-top:40px">
            <div class="pad-card" style="background:rgba(246,243,236,0.97); color:#0B1320; border-radius:26px; padding:34px; box-shadow:0 50px 100px -40px rgba(0,0,0,0.7); border:1px solid rgba(242,113,28,0.45)">
                @if (session('lead_email'))
                    @php $r = session('lead_role'); @endphp
                    <div class="up" data-lead-sent style="display:flex; flex-direction:column; gap:16px">
                        <div style="width:54px; height:54px; border-radius:50%; border:1.5px solid #F2711C; display:flex; align-items:center; justify-content:center">
                            <svg width="24" height="24" viewBox="0 0 24 24" aria-hidden="true"><path d="M5 12.5l4.5 4.5L19 7.5" fill="none" stroke="#C4520A" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"/></svg>
                        </div>
                        <h2 class="font-display" style="font-weight:700; font-size:28px; margin:0; letter-spacing:-0.02em">Thanks, {{ session('lead_name', 'there') }}. We're on it.</h2>
                        <p style="margin:0; font-size:15.5px; color:#4A5466; line-height:1.6">Someone from our team will be in touch shortly about your <strong style="color:#0B1320">{{ $r && !str_starts_with($r, 'Not sure') ? $r : 'role' }}</strong>. We've also sent a note to {{ session('lead_email') }}. Prefer to talk it through now?</p>
                        @if (setting('calendly_url'))
                            <a class="btn" href="{{ setting('calendly_url') }}" target="_blank" rel="noopener" style="text-align:center; background:#0B1320; color:#F6F3EC; text-decoration:none; font-weight:600; border-radius:999px; padding:17px; min-height:54px">Book a 20-minute consultation</a>
                        @endif
                        @if (setting('whatsapp'))
                            <a href="{{ site_whatsapp() }}" target="_blank" rel="noopener" style="text-align:center; color:#0B1320; text-decoration:none; font-weight:600; border-radius:999px; padding:15px; border:1px solid #D9D4CA; min-height:50px">Message us on WhatsApp</a>
                        @endif
                    </div>
                @else
                    <form method="POST" action="{{ route('lead.store') }}" novalidate data-lead-form style="display:flex; flex-direction:column; gap:16px">
                        @csrf
                        {{-- filled in by js/site.js --}}
                        <input type="hidden" name="page_url"><input type="hidden" name="referrer">
                        <input type="hidden" name="utm_source"><input type="hidden" name="utm_medium"><input type="hidden" name="utm_campaign">
                        {{-- spam trap: hidden from people, bots fill it in --}}
                        <div class="hp" aria-hidden="true"><label>Website <input type="text" name="website" tabindex="-1" autocomplete="off"></label></div>

                        <div>
                            <div style="font-size:12px; font-weight:600; letter-spacing:0.16em; text-transform:uppercase; color:#C4520A; margin-bottom:10px">Free · No commitment</div>
                            <h2 class="font-display" style="font-weight:700; font-size:28px; line-height:1.15; margin:0; letter-spacing:-0.02em">Tell us what your business needs.</h2>
                            <p style="margin:10px 0 0; font-size:15px; line-height:1.55; color:#4A5466">Share your requirements and we'll help you find the right staffing solution.</p>
                        </div>

                        <div class="lead-row">
                            <label @class(['lead-field', 'has-error' => $errors->has('name')])>Your name
                                <input type="text" name="name" value="{{ old('name') }}" autocomplete="name" required>
                                @error('name')<span class="field-error">{{ $message }}</span>@enderror
                            </label>
                            <label @class(['lead-field', 'has-error' => $errors->has('phone')])><span>Phone <span class="opt">(optional)</span></span>
                                <input type="tel" name="phone" value="{{ old('phone') }}" autocomplete="tel" placeholder="07…">
                                @error('phone')<span class="field-error">{{ $message }}</span>@enderror
                            </label>
                        </div>

                        <label @class(['lead-field', 'has-error' => $errors->has('role')])>Role
                            <select name="role" id="lead-role" required>
                                <option value="">Choose a role…</option>
                                @foreach ($departments as $dept)
                                    <optgroup label="{{ $dept['label'] }}">
                                        @foreach ($dept['roles'] as $role)
                                            <option value="{{ $role }}" @selected(old('role') === $role)>{{ $role }}</option>
                                        @endforeach
                                    </optgroup>
                                @endforeach
                                <option value="Not sure yet, I'd like advice" @selected(old('role') === "Not sure yet, I'd like advice")>Not sure yet, I'd like some advice</option>
                            </select>
                            @error('role')<span class="field-error">{{ $message }}</span>@enderror
                        </label>

                        <div style="display:flex; flex-direction:column; gap:7px">
                            <span style="font-size:14px; font-weight:600">Team size</span>
                            <div style="display:flex; gap:8px">
                                @foreach (['1' => '1', '2-5' => '2–5', '6+' => '6+'] as $val => $label)
                                    <label class="size-opt">
                                        <input type="radio" name="team_size" value="{{ $val }}" @checked(old('team_size', '1') === $val)>
                                        <span>{{ $label }}</span>
                                    </label>
                                @endforeach
                            </div>
                        </div>

                        <label @class(['lead-field', 'has-error' => $errors->has('email')])>Work email
                            <input type="email" name="email" value="{{ old('email') }}" placeholder="you@company.co.uk" autocomplete="email" required>
                            @error('email')<span class="field-error">{{ $message }}</span>@enderror
                        </label>

                        @if ($errors->has('team_size'))
                            <p role="alert" class="field-error">{{ $errors->first('team_size') }}</p>
                        @endif

                        <button class="btn" type="submit" style="font:inherit; font-weight:600; font-size:16px; background:#0B1320; color:#F6F3EC; border:0; border-radius:999px; min-height:56px; cursor:pointer; display:flex; align-items:center; justify-content:center; gap:10px">Talk to an Advisor <span aria-hidden="true" style="color:#F2711C">→</span></button>
                        <p style="margin:0; font-size:13px; color:#4A5466; text-align:center; line-height:1.5">Your details are never shared.</p>
                    </form>
                @endif
            </div>
        </div>
    </div>

    {{-- trust strip --}}
    <div style="position:relative; z-index:2; border-top:1px solid rgba(246,243,236,0.12); background:rgba(11,19,32,0.6); backdrop-filter:blur(10px)">
        <div style="max-width:1240px; margin:0 auto; padding:22px 28px; display:flex; align-items:center; gap:40px; flex-wrap:wrap">
            <div class="trust-facts" style="display:flex; gap:28px; flex-wrap:wrap; font-size:13px; color:#C9CFD9; flex:0 0 auto">
                <span style="display:inline-flex; gap:8px; align-items:center">
                    <svg width="16" height="16" viewBox="0 0 24 24" aria-hidden="true"><path d="M12 2l8 3v6c0 5-3.4 9.4-8 11-4.6-1.6-8-6-8-11V5z" fill="none" stroke="#F2711C" stroke-width="1.8"/></svg>
                    Member, London Chamber of Commerce
                </span>
                <span>UK Company No. {{ setting('company_no') }}</span>
                <span>UK GDPR data agreement as standard</span>
            </div>
            <div class="trust-mq" style="flex:1 1 300px; min-width:0; overflow:hidden; border-left:1px solid rgba(246,243,236,0.16); padding-left:32px">
                <div class="mq mq2 font-display" style="font-size:19px; color:#F6F3EC; white-space:nowrap; font-weight:500">
                    @for ($i = 0; $i < 2; $i++)
                        <span>Trusted by</span>
                        @foreach (config('sourcewise.clients') as $client)
                            <span style="color:#F2711C">{{ $client }}</span><span>·</span>
                        @endforeach
                    @endfor
                </div>
            </div>
        </div>
    </div>
</section>

{{-- ============ ROLE MARQUEE ============ --}}
<section aria-label="Roles we place" style="background:#F6F3EC; padding:34px 0; overflow:hidden; border-bottom:1px solid #E7E3DA">
    @php $marquee = ['Bookkeepers', 'Backend developers', 'Virtual assistants', 'SEO specialists', 'Customer support agents', 'Management accountants', 'QA engineers', 'Paid media managers', 'HR coordinators', 'Business analysts']; @endphp
    <div class="mq font-display" style="font-size:34px; color:#0B1320; white-space:nowrap; align-items:center; font-weight:700">
        @for ($i = 0; $i < 2; $i++)
            @foreach ($marquee as $m)
                <span>{{ $m }}</span><span style="color:#F2711C">✦</span>
            @endforeach
        @endfor
    </div>
</section>

{{-- ============ SERVICES ============ --}}
<section id="services" class="pad-m" style="max-width:1240px; margin:0 auto; padding:120px 28px; scroll-margin-top:20px">
    <div class="rv" style="display:flex; justify-content:space-between; align-items:flex-end; gap:32px; flex-wrap:wrap; margin-bottom:60px">
        <div style="max-width:680px">
            <div style="{{ $eyebrow }}"><span style="width:36px; height:1px; background:#C4520A"></span>Our services</div>
            <h2 class="h2 font-display" style="{{ $h2 }}; font-size:56px">Hiring made simple, <em style="color:#F2711C">for every department.</em></h2>
        </div>
        <p style="margin:0; font-size:16px; line-height:1.65; color:#4A5466; max-width:360px">Full-time professionals for the work that keeps your business running, priced per person, per month, all-inclusive.</p>
    </div>

    <div style="display:grid; grid-template-columns:repeat(auto-fit, minmax(min(100%, 340px), 1fr)); gap:24px">
        @foreach ($services as [$num, $title, $img, $alt, $desc, $tags])
            <article class="lift rv" style="background:#FFFFFF; border:1px solid #E7E3DA; border-radius:24px; overflow:hidden; display:flex; flex-direction:column">
                <div class="zoom" style="height:210px"><img src="{{ asset('images/'.$img) }}" alt="{{ $alt }}" style="width:100%; height:100%; object-fit:cover; display:block"></div>
                <div style="padding:30px; display:flex; flex-direction:column; gap:14px; flex:1">
                    <div style="font-size:12.5px; font-weight:600; letter-spacing:0.16em; color:#C4520A">{{ $num }}</div>
                    <h3 class="font-display" style="margin:0; font-weight:700; font-size:27px; letter-spacing:-0.02em">{{ $title }}</h3>
                    <p style="margin:0; font-size:15px; color:#4A5466; line-height:1.6">{{ $desc }}</p>
                    <div style="display:flex; flex-wrap:wrap; gap:6px; font-size:12.5px; color:#2B3444">
                        @foreach ($tags as $t)<span style="border:1px solid #E7E3DA; padding:5px 11px; border-radius:999px">{{ $t }}</span>@endforeach
                    </div>
                    <div style="margin-top:auto; padding-top:18px; border-top:1px solid #E7E3DA; display:flex; align-items:center">
                        <a href="#get-started" style="font-weight:600; text-decoration:none; font-size:14.5px; display:inline-flex; gap:8px">Find Your Professional <span class="arrow" aria-hidden="true">→</span></a>
                    </div>
                </div>
            </article>
        @endforeach
    </div>
    <p class="rv" style="text-align:center; margin:40px 0 0; font-size:15px; color:#4A5466">Don't see your role? <a href="#get-started" style="font-weight:600">Tell us what you need</a> and we'll find the right person.</p>
</section>

{{-- ============ SUCCESS STORIES (managed in Admin → Success stories) ============ --}}
@if (!empty($stories))
<section id="success-stories" class="pad-m" style="background:linear-gradient(180deg, #FFF4EA 0%, #FFFFFF 70%); border-top:1px solid #E7E3DA; padding:120px 0; scroll-margin-top:20px">
    <div style="max-width:1240px; margin:0 auto; padding:0 28px">
        <div class="rv" style="text-align:center; max-width:760px; margin:0 auto 56px">
            <div style="{{ $eyebrow }}"><span style="width:36px; height:1px; background:#C4520A"></span>Real people<span style="width:36px; height:1px; background:#C4520A"></span></div>
            <h2 class="h2 font-display" style="{{ $h2 }}; font-size:56px; color:#F2711C">Success Stories</h2>
            <p style="margin:18px auto 0; font-size:17px; line-height:1.65; color:#4A5466; max-width:620px">Real people, real careers, real transformations. See how our placements have changed lives and businesses.</p>
        </div>

        <div class="story-slider" id="story-slider" aria-roledescription="carousel" aria-label="Success stories">
        <div class="story-track" id="story-track">
            @foreach ($stories as $st)
                <figure class="rv lift story" style="margin:0; background:#FFFFFF; border:1px solid #F3D9C4; border-top:5px solid #F2711C; border-radius:24px; padding:32px; display:flex; flex-direction:column; gap:26px; box-shadow:0 30px 70px -50px rgba(196,82,10,0.45)">
                    <figcaption style="display:flex; gap:22px; align-items:flex-start">
                        <span style="position:relative; flex:0 0 auto">
                            @if ($st['img'])
                                <img class="story-photo" src="{{ asset('images/'.$st['img']) }}" alt="Photo of {{ $st['name'] }}" loading="lazy" style="width:124px; height:150px; object-fit:cover; border-radius:16px; display:block; border:3px solid #FFE3CC">
                            @else
                                <span aria-hidden="true" class="font-display story-photo" style="width:124px; height:150px; border-radius:16px; background:#FFE3CC; color:#C4520A; display:flex; align-items:center; justify-content:center; font-size:40px; font-weight:700">{{ mb_substr($st['name'], 0, 1) }}</span>
                            @endif
                            <span aria-hidden="true" style="position:absolute; right:-10px; bottom:-10px; width:36px; height:36px; border-radius:50%; background:#F2711C; border:3px solid #FFFFFF; display:flex; align-items:center; justify-content:center">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#FFFFFF" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12.5l4.5 4.5L19 7.5"/></svg>
                            </span>
                        </span>
                        <span style="padding-top:6px; min-width:0">
                            <strong class="font-display" style="display:block; font-size:22px; font-weight:700; letter-spacing:-0.01em">{{ $st['name'] }}</strong>
                            <span style="display:block; margin-top:6px; font-size:15px; font-weight:600; color:#C4520A">{{ $st['role'] }}</span>
                            @if ($st['company'])<span style="display:block; margin-top:4px; font-size:14px; color:#4A5466">{{ $st['company'] }}</span>@endif
                        </span>
                    </figcaption>
                    <blockquote class="story-quote" style="margin:0; position:relative; padding-left:34px">
                        <span aria-hidden="true" class="font-display" style="position:absolute; left:0; top:-8px; font-size:52px; line-height:1; color:#F2711C; font-weight:800">&ldquo;</span>
                        <p class="story-text" style="margin:0; font-size:15.5px; line-height:1.7; color:#2B3444; font-style:italic; white-space:pre-line">{{ $st['story'] }}</p>
                        <button type="button" class="story-more" hidden style="margin-top:12px; padding:0; background:none; border:0; font:inherit; font-size:14.5px; font-weight:600; color:#C4520A; cursor:pointer; text-decoration:underline; text-underline-offset:4px">Read more</button>
                    </blockquote>
                </figure>
            @endforeach
        </div>
        <div class="story-nav" id="story-nav">
            <button type="button" class="story-arrow" data-dir="-1" aria-label="Previous story">←</button>
            <div class="story-dots" id="story-dots"></div>
            <button type="button" class="story-arrow" data-dir="1" aria-label="Next story">→</button>
        </div>
        </div>
    </div>
</section>
@endif

{{-- ============ TESTIMONIALS (managed in Admin → Testimonials) ============ --}}
@if (!empty($quotes))
<section id="testimonials" class="pad-m" style="max-width:1240px; margin:0 auto; padding:120px 28px; scroll-margin-top:20px">
    <div class="quotes-row">
        <div class="rv quotes-head">
            <div style="{{ $eyebrow }}"><span style="width:36px; height:1px; background:#C4520A"></span>Client stories</div>
            <h2 class="h2 font-display" style="font-weight:800; font-size:44px; line-height:1.08; letter-spacing:-0.035em; margin:0">What UK businesses say about <em style="color:#F2711C">working with us.</em></h2>
        </div>
        @foreach ($quotes as [$q, $name, $title])
            <figure class="rv lift quote-card" style="margin:0; background:#FFFFFF; border:1px solid #E7E3DA; border-radius:24px; padding:34px; display:flex; flex-direction:column; gap:22px">
                <div class="font-display" style="font-size:72px; line-height:0.6; color:#F2711C; height:30px; font-weight:800" aria-hidden="true">“</div>
                <div><blockquote class="story-text" style="margin:0; font-size:16px; line-height:1.7; color:#2B3444; white-space:pre-line">{{ $q }}</blockquote><button type="button" class="story-more" hidden style="margin-top:12px; padding:0; background:none; border:0; font:inherit; font-size:14.5px; font-weight:600; color:#C4520A; cursor:pointer; text-decoration:underline; text-underline-offset:4px">Read more</button></div>
                <figcaption style="margin-top:auto; display:flex; align-items:center; gap:14px; padding-top:20px; border-top:1px solid #E7E3DA">
                    <span aria-hidden="true" class="font-display" style="width:46px; height:46px; border-radius:50%; background:#FFE3CC; color:#C4520A; display:flex; align-items:center; justify-content:center; font-size:18px; font-weight:700">{{ mb_substr($name, 0, 1) }}</span>
                    <span><strong style="display:block; font-size:15px">{{ $name }}</strong>@if ($title)<span style="font-size:14px; color:#4A5466">{{ $title }}</span>@endif</span>
                </figcaption>
            </figure>
        @endforeach
    </div>
</section>
@endif

{{-- ============ ROLE DIRECTORY ============ --}}
<section id="roles" class="pad-m" style="background:#FFFFFF; border-top:1px solid #E7E3DA; border-bottom:1px solid #E7E3DA; padding:120px 0; scroll-margin-top:20px">
    <div class="in" style="max-width:1240px; margin:0 auto; padding:0 28px">
        <div class="rv" style="text-align:center; max-width:820px; margin:0 auto 44px">
            <div style="{{ $eyebrow }}"><span style="width:36px; height:1px; background:#C4520A"></span>Who could join your team?<span style="width:36px; height:1px; background:#C4520A"></span></div>
            <h2 class="h2 font-display" style="font-weight:800; font-size:58px; line-height:1.03; letter-spacing:-0.035em; margin:0 0 20px">Find the <em style="color:#F2711C">people</em> your business needs.</h2>
            <p style="margin:0; font-size:17px; line-height:1.65; color:#4A5466">From bookkeepers and assistants to developers and marketers. Pick a role and we'll send you three matching profiles, each one ready to work in your systems on UK hours.</p>
        </div>

        <div class="rv tab-row" role="tablist" aria-label="Filter roles by department" id="dept-tabs" style="display:flex; flex-wrap:wrap; justify-content:center; gap:8px; margin-bottom:40px">
            <button type="button" role="tab" class="tab on" data-dept="all">All roles <span style="font-size:12px; font-weight:500; opacity:.7">{{ collect($departments)->sum(fn($d) => count($d['roles'])) }}</span></button>
            @foreach ($departments as $key => $d)
                <button type="button" role="tab" class="tab" data-dept="{{ $key }}">{{ $d['label'] }} <span style="font-size:12px; font-weight:500; opacity:.7">{{ count($d['roles']) }}</span></button>
            @endforeach
        </div>

        <div class="rv" id="role-pills" style="display:flex; flex-wrap:wrap; justify-content:center; gap:12px; max-width:1080px; margin:0 auto">
            @foreach ($departments as $key => $d)
                @foreach ($d['roles'] as $role)
                    <a class="pill" href="#get-started" data-dept="{{ $key }}" data-role="{{ $role }}" style="display:inline-flex; align-items:center; gap:10px; padding:15px 24px; border-radius:999px; border:1px solid #D9D4CA; background:#FFFFFF; color:#0B1320; text-decoration:none; font-size:16px; font-weight:500; min-height:52px">{{ $role }}<span class="pa" aria-hidden="true" style="color:#A7B0BF; font-size:15px">↗</span></a>
                @endforeach
            @endforeach
        </div>

        <div style="text-align:center; margin-top:16px">
            <button type="button" id="roles-more" hidden style="display:none; font:inherit; font-size:14px; font-weight:600; color:#C4520A; background:none; border:1px solid #F3D9C4; border-radius:999px; padding:0 20px; min-height:42px; align-items:center; gap:8px; cursor:pointer"></button>
        </div>

        <div class="rv" style="display:flex; flex-direction:column; align-items:center; gap:14px; margin-top:36px">
            <a class="btn" href="#get-started" style="background:#0B1320; color:#F6F3EC; text-decoration:none; font-weight:600; font-size:16px; padding:18px 32px; border-radius:999px; min-height:56px; display:inline-flex; align-items:center; gap:12px">Request a role <span aria-hidden="true" style="color:#F2711C">→</span></a>
            <span style="font-size:14px; color:#4A5466">Can't see the role you need? We recruit to your brief.</span>
        </div>
    </div>
</section>

{{-- ============ CALCULATOR ============ --}}
<section id="calculator" class="pad-m" style="background:#0B1320; color:#F6F3EC; padding:120px 0">
    <div class="in calc-wrap" style="max-width:1240px; margin:0 auto; padding:0 28px; display:flex; flex-wrap:wrap; gap:72px; align-items:center">
        <div class="rv" style="flex:1 1 440px; min-width:0">
            <div style="display:inline-flex; align-items:center; gap:12px; font-size:12.5px; font-weight:600; letter-spacing:0.18em; text-transform:uppercase; color:#F2711C; margin-bottom:20px"><span style="width:36px; height:1px; background:#F2711C"></span>The real cost of hiring</div>
            <h2 class="h2 font-display" style="font-weight:800; font-size:52px; line-height:1.06; letter-spacing:-0.035em; margin:0 0 24px">Employer NI is now 15%. <em style="color:#F2711C">A UK hire costs more than the salary.</em></h2>
            <p style="font-size:17px; line-height:1.7; color:#C9CFD9; margin:0">Since April 2025, employers pay 15% National Insurance on earnings above £5,000, plus pension contributions, recruitment fees, equipment and office space. A Sourcewise professional is one all-inclusive monthly fee.</p>
        </div>

        <div class="rv pad-card" id="calc" style="flex:1 1 480px; min-width:0; background:#131E31; border:1px solid rgba(242,113,28,0.3); border-radius:26px; padding:40px">
            <label style="display:flex; justify-content:space-between; align-items:baseline; gap:12px; font-size:14.5px; color:#A7B0BF">UK salary for the role<strong class="font-display" id="c-salary-big" style="font-weight:700; font-size:34px; color:#F6F3EC">£35,000</strong></label>
            <input type="range" id="c-range" min="22000" max="90000" step="1000" value="35000" aria-label="UK salary for the role" style="width:100%; margin:20px 0 30px; height:28px">
            <div style="display:flex; flex-direction:column; gap:14px; font-size:15px">
                <div style="display:flex; justify-content:space-between; color:#A7B0BF"><span>Salary</span><span style="color:#F6F3EC" id="c-salary">£35,000</span></div>
                <div style="display:flex; justify-content:space-between; gap:12px; color:#A7B0BF"><span>Employer NI · 15% above £5,000</span><span style="color:#F6F3EC; white-space:nowrap">+ <span id="c-ni"></span></span></div>
                <div style="display:flex; justify-content:space-between; gap:12px; color:#A7B0BF"><span>Pension · 3% of qualifying earnings</span><span style="color:#F6F3EC; white-space:nowrap">+ <span id="c-pen"></span></span></div>
                <div style="height:1px; background:rgba(246,243,236,0.14)"></div>
                <div style="display:flex; justify-content:space-between; align-items:baseline; gap:12px; flex-wrap:wrap"><span style="font-weight:600">Annual cost, before recruitment &amp; equipment</span><strong class="font-display" id="c-total" style="font-weight:700; font-size:30px; color:#F2711C"></strong></div>
                <div style="display:flex; justify-content:space-between; color:#A7B0BF"><span>Per month</span><span style="color:#F6F3EC" id="c-month"></span></div>
            </div>
            <div style="margin-top:30px; border-top:1px solid rgba(242,113,28,0.3); padding-top:26px; display:flex; justify-content:space-between; align-items:center; gap:18px; flex-wrap:wrap">
                <div>
                    <div style="font-size:13px; color:#A7B0BF">Sourcewise dedicated professional</div>
                    <div class="font-display" style="font-size:30px; font-weight:700">See what I'd pay</div>
                </div>
                <a class="btn calc-cta" href="#get-started" style="background:#F2711C; color:#0B1320; text-decoration:none; font-weight:600; padding:15px 24px; border-radius:999px; min-height:50px; display:inline-flex; align-items:center; justify-content:center; gap:10px">Get a quote <span aria-hidden="true">→</span></a>
            </div>
        </div>
    </div>
</section>

{{-- ============ HOW IT WORKS ============ --}}
<section id="how" class="pad-m" style="max-width:1240px; margin:0 auto; padding:120px 28px; scroll-margin-top:20px">
    <div class="rv" style="text-align:center; max-width:760px; margin:0 auto 64px">
        <div style="{{ $eyebrow }}"><span style="width:36px; height:1px; background:#C4520A"></span>How it works<span style="width:36px; height:1px; background:#C4520A"></span></div>
        <h2 class="h2 font-display" style="{{ $h2 }}; font-size:56px">From first call to first day <em style="color:#F2711C; white-space:nowrap">in 3–4 weeks.</em></h2>
    </div>
    <ol style="list-style:none; margin:0; padding:0; display:grid; grid-template-columns:repeat(auto-fit, minmax(min(100%, 200px), 1fr)); border-top:1px solid #D9D4CA">
        @foreach ($steps as [$n, $when, $title, $text])
            <li class="rv" style="padding:32px {{ $loop->last ? '0' : '24px' }} 0 0">
                <div class="font-display" style="font-size:46px; color:#F2711C; line-height:1; font-weight:800; letter-spacing:-0.035em">{{ $n }}</div>
                <div style="font-size:12.5px; font-weight:600; letter-spacing:0.12em; text-transform:uppercase; color:#C4520A; margin:18px 0 8px">{{ $when }}</div>
                <h3 style="margin:0 0 8px; font-size:19px; font-weight:600">{{ $title }}</h3>
                <p style="margin:0; font-size:15px; color:#4A5466; line-height:1.6">{{ $text }}</p>
            </li>
        @endforeach
    </ol>
</section>

{{-- ============ COMPARISON ============ --}}
<section id="compare" class="pad-m" style="background:#FFFFFF; border-top:1px solid #E7E3DA; border-bottom:1px solid #E7E3DA; padding:120px 0; scroll-margin-top:20px">
    <div style="max-width:1240px; margin:0 auto; padding:0 28px; display:flex; flex-wrap:wrap; gap:64px; align-items:flex-start">
        <div class="rv" style="flex:1 1 340px; min-width:0">
            <div style="{{ $eyebrow }}"><span style="width:36px; height:1px; background:#C4520A"></span>Why Sourcewise</div>
            <h2 class="h2 font-display" style="font-weight:800; font-size:50px; line-height:1.06; letter-spacing:-0.035em; margin:0 0 22px">Not outsourcing. <em style="color:#F2711C">Your own team member,</em> based offshore.</h2>
            <p style="font-size:16px; line-height:1.7; color:#4A5466; margin:0 0 30px">A named person who works only for you, in your tools, to your standards. You direct the work. We take care of everything else.</p>
            <div class="zoom" style="border-radius:22px; height:300px"><img src="{{ setting_image('img_compare') }}" alt="Professional working at a laptop" style="width:100%; height:100%; object-fit:cover; display:block; border-radius:22px"></div>
        </div>

        @php
            $rows = [
                ['Monthly cost', 'Fixed, all-inclusive', false, 'Salary + 15% NI + pension', 'Hourly, varies'],
                ['Dedicated to you', '✓ Full-time, exclusive', true, '✓', 'Often shared'],
                ['You interview & choose', '✓', true, '✓', '✓'],
                ['Payroll, HR & equipment', '✓ Handled by us', true, 'You manage', 'You manage'],
                ["If it doesn't work out", 'Free replacement, 30 days', true, 'Restart hiring', 'Restart search'],
                ['Commitment', 'Rolling monthly', false, 'Employment contract', 'Per project'],
                ['UK GDPR data agreement', '✓ As standard', true, 'Not needed', 'Varies'],
            ];
        @endphp
        <div class="rv" style="flex:1.4 1 560px; min-width:0; overflow-x:auto">
            <table class="cmp">
                <thead>
                    <tr><th scope="col" style="color:#4A5466; font-weight:500"></th><th scope="col" class="us">Sourcewise</th><th scope="col">UK in-house hire</th><th scope="col">Freelancer</th></tr>
                </thead>
                <tbody>
                    @foreach ($rows as [$label, $us, $ok, $inhouse, $free])
                        <tr><th scope="row">{{ $label }}</th><td class="us {{ $ok ? 'ok' : '' }}">{{ $us }}</td><td>{{ $inhouse }}</td><td>{{ $free }}</td></tr>
                    @endforeach
                </tbody>
            </table>
        </div>
    </div>
</section>

{{-- ============ GUARANTEE ============ --}}
<section class="pad-m" style="position:relative; background:#0B1320; color:#F6F3EC; padding:120px 0; overflow:hidden">
    @if (setting_image('img_guarantee'))<img src="{{ setting_image('img_guarantee') }}" alt="" aria-hidden="true" style="position:absolute; inset:0; width:100%; height:100%; object-fit:cover; opacity:0.14">@endif
    <div style="position:relative; max-width:1240px; margin:0 auto; padding:0 28px">
        <div class="rv" style="display:flex; justify-content:space-between; align-items:flex-end; gap:32px; flex-wrap:wrap; margin-bottom:56px">
            <h2 class="h2 font-display" style="{{ $h2 }}; font-size:56px; max-width:640px">The Sourcewise guarantee. <em style="color:#F2711C">Nothing to lose.</em></h2>
            <a class="btn" href="#get-started" style="background:#F2711C; color:#0B1320; text-decoration:none; font-weight:600; padding:16px 28px; border-radius:999px; min-height:52px; display:inline-flex; align-items:center">Start risk-free</a>
        </div>
        <div style="display:grid; grid-template-columns:repeat(auto-fit, minmax(min(100%, 250px), 1fr)); gap:1px; background:rgba(242,113,28,0.3); border:1px solid rgba(242,113,28,0.3); border-radius:24px; overflow:hidden">
            @foreach ($guarantees as [$big, $title, $text])
                <div class="rv" style="background:#0F1A2B; padding:36px 32px">
                    <div class="font-display" style="font-size:44px; color:#F2711C; line-height:1; font-weight:800; letter-spacing:-0.035em">{{ $big }}</div>
                    <h3 style="margin:20px 0 10px; font-size:18px; font-weight:600">{{ $title }}</h3>
                    <p style="margin:0; color:#A7B0BF; font-size:15px; line-height:1.6">{{ $text }}</p>
                </div>
            @endforeach
        </div>
    </div>
</section>

{{-- ============ DEPARTMENT SPOTLIGHT ============ --}}
<section id="spotlight" class="pad-m" style="padding:80px 28px">
    <div style="max-width:1240px; margin:0 auto">
        <div class="rv tab-row" role="tablist" aria-label="Department spotlight" style="display:flex; flex-wrap:wrap; gap:8px; margin-bottom:18px">
            @foreach ($spots as $i => $s)
                <button type="button" role="tab" class="tab tab-spot {{ $i === 0 ? 'on' : '' }}" data-group="spot" data-idx="{{ $i }}">{{ $s['label'] }}</button>
            @endforeach
        </div>

        <div class="rv" style="border-radius:32px; overflow:hidden; background:#0B1320; color:#F6F3EC; position:relative; box-shadow:0 60px 120px -60px rgba(11,19,32,0.7)">
            <div aria-hidden="true" style="position:absolute; width:520px; height:520px; border-radius:50%; background:rgba(255,255,255,0.05); left:-180px; top:-220px"></div>
            @foreach ($spots as $i => $s)
                <div data-panel="spot" data-idx="{{ $i }}" class="swap" @if($i !== 0) hidden @endif style="display:flex; flex-wrap:wrap; position:relative">
                    <div class="pad-spot" style="flex:1.6 1 600px; min-width:0; padding:44px 48px; position:relative; box-sizing:border-box">
                        <div style="display:inline-flex; align-items:center; gap:14px; font-size:12px; font-weight:600; letter-spacing:0.22em; text-transform:uppercase; color:#FF9A3C"><span style="width:40px; height:1px; background:#FF9A3C"></span>{{ $s['label'] }}</div>
                        <h2 class="h2 font-display" style="font-weight:800; font-size:40px; line-height:1.04; letter-spacing:-0.035em; margin:16px 0">{{ $s['h1'] }}<br><em style="color:#F2711C">{{ $s['h2'] }}</em></h2>
                        <p style="margin:0 0 24px; font-size:16px; line-height:1.6; color:#C9CFD9; max-width:600px">{{ $s['body'] }}</p>
                        <div style="display:grid; grid-template-columns:repeat(auto-fit, minmax(min(100%, 240px), 1fr)); gap:10px; margin-bottom:28px">
                            @foreach ($s['checks'] as $c)
                                <div style="display:flex; gap:12px; align-items:center; padding:14px 16px; border-radius:14px; background:rgba(255,255,255,0.07); border:1px solid rgba(246,243,236,0.2)">
                                    <span style="flex:0 0 28px; height:28px; border-radius:50%; background:rgba(255,154,60,0.18); display:flex; align-items:center; justify-content:center"><svg width="13" height="13" viewBox="0 0 24 24" aria-hidden="true"><path d="M5 12.5l4.5 4.5L19 7.5" fill="none" stroke="#FF9A3C" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/></svg></span>
                                    <span style="font-size:14.5px; line-height:1.45">{{ $c }}</span>
                                </div>
                            @endforeach
                        </div>
                        <a class="btn" href="#get-started" style="background:#F2711C; color:#0B1320; text-decoration:none; font-weight:600; font-size:16px; padding:15px 28px; border-radius:999px; min-height:52px; display:inline-flex; align-items:center; gap:10px">{{ $s['cta'] }} <span aria-hidden="true">→</span></a>
                    </div>
                    <div class="zoom spot-img" style="flex:1 1 380px; min-width:0; position:relative">
                        <img src="{{ asset('images/'.$s['img']) }}" alt="{{ $s['alt'] }}" style="position:absolute; inset:0; width:100%; height:100%; object-fit:cover; display:block">
                        <div aria-hidden="true" style="position:absolute; inset:0; background:linear-gradient(90deg, rgba(11,19,32,0.55) 0%, rgba(11,19,32,0) 30%)"></div>
                    </div>
                </div>
            @endforeach
        </div>
    </div>
</section>

{{-- ============ WHO'S BEHIND ============ --}}
<section class="pad-m" style="background:#FFFFFF; border-top:1px solid #E7E3DA; padding:120px 0">
    <div style="max-width:1240px; margin:0 auto; padding:0 28px; display:flex; flex-wrap:wrap; gap:72px; align-items:center">
        <div class="rv" style="flex:0 1 400px; min-width:0; position:relative">
            <div style="aspect-ratio:4 / 5; border-radius:26px; background:url(<?= asset('images/manish.png') ?>); display:flex; align-items:center; justify-content:center; color:#4A5466; font-size:14px; text-align:center; padding:24px; box-sizing:border-box;background-size:100% 100%;box-shadow:0px 0px 3px grey;"></div>
        </div>
        <div class="rv" style="flex:1 1 480px; min-width:0">
            <div style="{{ $eyebrow }}"><span style="width:36px; height:1px; background:#C4520A"></span>Who's behind Sourcewise</div>
            <h2 class="h2 font-display" style="font-weight:800; font-size:48px; line-height:1.08; letter-spacing:-0.035em; margin:0 0 24px">Built for UK businesses. <em style="color:#F2711C">Powered by talent across India.</em></h2>
            <p class="font-display" style="font-size:19px; line-height:1.6; margin:0 0 16px; font-weight:500">Sourcewise was built with a simple belief: businesses should be able to find the right people without the complexity and cost of traditional hiring.</p>
            <p style="font-size:16px; line-height:1.7; margin:0 0 16px; color:#2B3444">Since 2018, we've been helping UK businesses build dedicated offshore teams by connecting them with skilled professionals from across India. We believe in giving our clients the freedom to interview, choose and work directly with their professionals, while we take care of employment, equipment and ongoing management.</p>
            <p style="font-size:16px; line-height:1.7; margin:0 0 24px; color:#2B3444; font-weight:600">No shared resources. No unnecessary complexity. Just dedicated people who become an extension of your team.</p>
            <p style="font-size:15px; margin:0 0 34px; color:#4A5466"><strong style="color:#0B1320">Manish Gupta</strong> · Director, Sourcewise</p>
            <div style="display:grid; grid-template-columns:repeat(auto-fit, minmax(min(100%, 170px), 1fr)); border-top:1px solid #D9D4CA">
                <div style="padding:18px 16px 0 0"><div style="font-size:11.5px; letter-spacing:0.14em; color:#4A5466; font-weight:600">UK COMPANY NO.</div><div style="font-weight:600; margin-top:6px">{{ setting('company_no') }}</div></div>
                <div style="padding:18px 16px 0 0"><div style="font-size:11.5px; letter-spacing:0.14em; color:#4A5466; font-weight:600">INDIA GSTIN</div><div style="font-weight:600; margin-top:6px">{{ setting('gstin') }}</div></div>
                <div style="padding:18px 0 0 0"><div style="font-size:11.5px; letter-spacing:0.14em; color:#4A5466; font-weight:600">MEMBER</div><div style="font-weight:600; margin-top:6px">London Chamber of Commerce</div></div>
            </div>
        </div>
    </div>
</section>

{{-- ============ SECURITY ============ --}}
<section id="security" class="pad-m" style="max-width:1240px; margin:0 auto; padding:120px 28px; scroll-margin-top:20px">
    <div class="rv" style="display:flex; justify-content:space-between; align-items:flex-end; gap:32px; flex-wrap:wrap; margin-bottom:56px">
        <div style="max-width:680px">
            <div style="{{ $eyebrow }}"><span style="width:36px; height:1px; background:#C4520A"></span>Security &amp; compliance</div>
            <h2 class="h2 font-display" style="font-weight:800; font-size:52px; line-height:1.06; letter-spacing:-0.035em; margin:0">Your data stays protected <em style="color:#F2711C">under UK GDPR.</em></h2>
        </div>
        <p style="margin:0; font-size:15.5px; line-height:1.65; color:#4A5466; max-width:380px">Offshore access to UK data is still a restricted transfer, so the paperwork and controls are in place before day one.</p>
    </div>
    @php
        $sec = [
            ['Data Processing Agreement', 'UK GDPR transfer terms, signed as standard.', '<path d="M12 2l8 3v6c0 5-3.4 9.4-8 11-4.6-1.6-8-6-8-11V5z" fill="none" stroke="#C4520A" stroke-width="1.5"/><path d="M8.5 12l2.4 2.3 4.6-4.6" fill="none" stroke="#C4520A" stroke-width="1.5" stroke-linecap="round"/>'],
            ['NDA & IP assignment', 'Signed by every team member. All work belongs to you.', '<rect x="5" y="3" width="14" height="18" rx="2" fill="none" stroke="#C4520A" stroke-width="1.5"/><path d="M9 8h6M9 12h6M9 16h3" stroke="#C4520A" stroke-width="1.5" stroke-linecap="round"/>'],
            ['MFA & VPN access', 'Least-privilege access to only the systems they need.', '<rect x="4" y="10" width="16" height="11" rx="2" fill="none" stroke="#C4520A" stroke-width="1.5"/><path d="M8 10V7a4 4 0 018 0v3" fill="none" stroke="#C4520A" stroke-width="1.5"/>'],
            ['Managed devices', 'Company laptops with download and copy controls.', '<rect x="3" y="4" width="18" height="12" rx="2" fill="none" stroke="#C4520A" stroke-width="1.5"/><path d="M8 20h8M12 16v4" stroke="#C4520A" stroke-width="1.5" stroke-linecap="round"/>'],
            ['72-hour breach notice', 'Written into your contract, in line with UK GDPR.', '<circle cx="12" cy="12" r="9" fill="none" stroke="#C4520A" stroke-width="1.5"/><path d="M12 7v5l3 2" fill="none" stroke="#C4520A" stroke-width="1.5" stroke-linecap="round"/>'],
            ['Directly employed', 'No sub-contractors. Your team is employed by Sourcewise.', '<circle cx="9" cy="8" r="3.5" fill="none" stroke="#C4520A" stroke-width="1.5"/><path d="M3 20c.8-3.4 3.2-5 6-5s5.2 1.6 6 5M16 11l2 2 4-4" fill="none" stroke="#C4520A" stroke-width="1.5" stroke-linecap="round"/>'],
        ];
    @endphp
    <ul style="list-style:none; margin:0; padding:0; display:grid; grid-template-columns:repeat(auto-fit, minmax(min(100%, 330px), 1fr)); gap:1px; background:#E7E3DA; border:1px solid #E7E3DA; border-radius:24px; overflow:hidden">
        @foreach ($sec as [$title, $text, $icon])
            <li class="rv" style="background:#FFFFFF; padding:32px">
                <svg width="28" height="28" viewBox="0 0 24 24" aria-hidden="true">{!! $icon !!}</svg>
                <h3 style="margin:18px 0 8px; font-size:17px; font-weight:600">{{ $title }}</h3>
                <p style="margin:0; font-size:14.5px; color:#4A5466; line-height:1.6">{{ $text }}</p>
            </li>
        @endforeach
    </ul>
</section>

{{-- ============ BLOG (latest 3 published articles, managed in Admin → Blog) ============ --}}
@if ($posts->isNotEmpty())
<section id="blog" class="pad-m" style="border-top:1px solid #E7E3DA; padding:120px 0; scroll-margin-top:20px">
    <div class="in" style="max-width:1240px; margin:0 auto; padding:0 28px">
        <div class="rv" style="display:flex; justify-content:space-between; align-items:flex-end; gap:24px; flex-wrap:wrap; margin-bottom:48px">
            <div style="max-width:680px">
                <div style="{{ $eyebrow }}"><span style="width:36px; height:1px; background:#C4520A"></span>From the blog</div>
                <h2 class="h2 font-display" style="{{ $h2 }}; font-size:52px">Guides for <em style="color:#F2711C">hiring offshore.</em></h2>
            </div>
            <a href="{{ route('blog.index') }}" style="font-weight:600; font-size:15px; text-decoration:none; display:inline-flex; gap:8px; align-items:center">View all articles <span class="arrow" aria-hidden="true">→</span></a>
        </div>
        <div style="display:grid; grid-template-columns:repeat(auto-fit, minmax(min(100%, 320px), 1fr)); gap:28px">
            @foreach ($posts as $post)
                @include('blog._card', ['post' => $post])
            @endforeach
        </div>
    </div>
</section>
@endif

{{-- ============ FAQ ============ --}}
<section id="faq" class="pad-m" style="background:#FFFFFF; border-top:1px solid #E7E3DA; padding:120px 0; scroll-margin-top:20px">
    <div style="max-width:1240px; margin:0 auto; padding:0 28px; display:flex; flex-wrap:wrap; gap:64px">
        <div class="rv" style="flex:1 1 320px; min-width:0">
            <div style="{{ $eyebrow }}"><span style="width:36px; height:1px; background:#C4520A"></span>FAQ</div>
            <h2 class="h2 font-display" style="font-weight:800; font-size:50px; line-height:1.06; letter-spacing:-0.035em; margin:0 0 22px">Questions UK clients ask.</h2>
            <p style="font-size:15.5px; color:#4A5466; line-height:1.65; margin:0">Anything else? <a href="mailto:{{ setting('email') }}" style="font-weight:600">{{ setting('email') }}</a> or <a href="{{ site_tel() }}" style="font-weight:600">{{ setting('phone') }}</a>.</p>
        </div>
        <div class="rv" style="flex:1.6 1 520px; min-width:0; border-top:1px solid #D9D4CA">
            @foreach ($faqs as $i => [$q, $a])
                <details class="faq-item" name="faq" @if($i === 0) open @endif>
                    <summary>{{ $q }}<span class="ico" aria-hidden="true"></span></summary>
                    <p class="up">{{ $a }}</p>
                </details>
            @endforeach
        </div>
    </div>
</section>

{{-- ============ FINAL CTA ============ --}}
<section style="position:relative; background:#0B1320; color:#F6F3EC; overflow:hidden">
    @if (setting_image('img_cta'))<img src="{{ setting_image('img_cta') }}" alt="" aria-hidden="true" style="position:absolute; inset:0; width:100%; height:100%; object-fit:cover; opacity:0.22">@endif
    <div aria-hidden="true" style="position:absolute; inset:0; background:linear-gradient(180deg, rgba(11,19,32,0.7), rgba(11,19,32,0.92))"></div>
    <div class="rv pad-m" style="position:relative; max-width:960px; margin:0 auto; padding:130px 28px; text-align:center">
        <div style="display:inline-flex; align-items:center; gap:12px; font-size:12.5px; font-weight:600; letter-spacing:0.18em; text-transform:uppercase; color:#F2711C; margin-bottom:24px"><span style="width:36px; height:1px; background:#F2711C"></span>Start this month<span style="width:36px; height:1px; background:#F2711C"></span></div>
        <h2 class="h2 font-display" style="font-weight:800; font-size:64px; line-height:1.02; letter-spacing:-0.035em; margin:0 0 22px">Ready to build your <em style="color:#F2711C">offshore team?</em></h2>
        <p style="margin:0 auto 40px; font-size:18px; color:#C9CFD9; line-height:1.65; max-width:600px">Tell us the role. We'll send 3 matching profiles and your monthly price, free and with no commitment.</p>
        <div style="display:flex; gap:14px; justify-content:center; flex-wrap:wrap">
            <a class="btn" href="#get-started" style="background:#F2711C; color:#0B1320; text-decoration:none; font-weight:600; font-size:16px; padding:18px 32px; border-radius:999px; min-height:56px; display:inline-flex; align-items:center; gap:10px">Talk to an Advisor <span aria-hidden="true">→</span></a>
            <a class="ghost" href="{{ site_tel() }}" style="color:#F6F3EC; text-decoration:none; font-weight:600; font-size:16px; padding:18px 32px; border:1px solid rgba(246,243,236,0.35); border-radius:999px; min-height:56px; display:inline-flex; align-items:center">Call {{ setting('phone') }}</a>
        </div>
    </div>
</section>

@include('partials.footer')



@endsection

@push('scripts')
<script>
(function () {
    // ---- success stories: clamp long stories, add "Read more" ----
    document.querySelectorAll('.story, .quote-card').forEach(function (card) {
        var text = card.querySelector('.story-text'), btn = card.querySelector('.story-more');
        text.style.display = '-webkit-box';
        text.style.webkitBoxOrient = 'vertical';
        text.style.webkitLineClamp = '7';
        text.style.overflow = 'hidden';
        if (text.scrollHeight <= text.clientHeight + 2) return; // short story, no button needed
        btn.hidden = false;
        btn.addEventListener('click', function () {
            var open = text.style.webkitLineClamp === 'unset';
            text.style.webkitLineClamp = open ? '7' : 'unset';
            btn.textContent = open ? 'Read more' : 'Show less';
        });
    });

    // ---- success stories slider: auto-advances, pauses on hover/focus/touch ----
    var track = document.getElementById('story-track');
    if (track) {
        var slider = document.getElementById('story-slider');
        var nav = document.getElementById('story-nav');
        var dotBox = document.getElementById('story-dots');
        var cards = track.children;
        var DELAY = 5000, timer = null, paused = false, stopped = false;

        var step = function () {
            return cards.length > 1 ? cards[1].offsetLeft - cards[0].offsetLeft : track.clientWidth;
        };
        var pages = function () {
            var perView = Math.max(1, Math.round(track.clientWidth / step()));
            return Math.max(1, cards.length - perView + 1);
        };
        var current = function () { return Math.round(track.scrollLeft / step()); };
        var go = function (i) {
            var n = pages();
            track.scrollTo({ left: ((i % n) + n) % n * step(), behavior: 'smooth' });
        };
        var buildDots = function () {
            var n = pages();
            nav.hidden = n <= 1;
            dotBox.innerHTML = '';
            for (var i = 0; i < n; i++) {
                var d = document.createElement('button');
                d.type = 'button';
                d.setAttribute('aria-label', 'Go to story ' + (i + 1));
                d.addEventListener('click', (function (k) { return function () { go(k); restart(); }; })(i));
                dotBox.appendChild(d);
            }
            paintDots();
        };
        var paintDots = function () {
            var c = current();
            Array.prototype.forEach.call(dotBox.children, function (d, i) { d.classList.toggle('on', i === c); });
        };
        var tick = function () { if (!paused && !stopped) go(current() + 1); };
        var restart = function () {
            clearInterval(timer);
            if (!stopped && pages() > 1) timer = setInterval(tick, DELAY);
        };

        nav.querySelectorAll('.story-arrow').forEach(function (b) {
            b.addEventListener('click', function () { go(current() + Number(b.dataset.dir)); restart(); });
        });
        track.addEventListener('scroll', function () { window.requestAnimationFrame(paintDots); }, { passive: true });
        slider.addEventListener('mouseenter', function () { paused = true; });
        slider.addEventListener('mouseleave', function () { paused = false; });
        slider.addEventListener('focusin', function () { paused = true; });
        slider.addEventListener('focusout', function () { paused = false; });
        track.addEventListener('touchstart', function () { paused = true; }, { passive: true });
        track.addEventListener('touchend', function () { paused = false; restart(); }, { passive: true });
        // once someone opens a long story, stop moving it away from them
        track.querySelectorAll('.story-more').forEach(function (b) {
            b.addEventListener('click', function () { stopped = true; clearInterval(timer); });
        });
        window.addEventListener('resize', function () { buildDots(); restart(); });

        if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) stopped = true;
        buildDots();
        restart();
    }

    // ---- generic tab groups (spotlight) ----
    document.querySelectorAll('[data-group]').forEach(function (btn) {
        btn.addEventListener('click', function () {
            var g = btn.dataset.group, i = btn.dataset.idx;
            document.querySelectorAll('[data-group="' + g + '"]').forEach(function (b) {
                b.classList.toggle('on', b === btn);
            });
            document.querySelectorAll('[data-panel="' + g + '"]').forEach(function (p) {
                p.hidden = p.dataset.idx !== i;
            });
        });
    });

    // ---- role directory: department filter ----
    var deptBtns = document.querySelectorAll('#dept-tabs [data-dept]');
    var pills = document.querySelectorAll('#role-pills .pill');
    var pillBox = document.getElementById('role-pills');
    var moreBtn = document.getElementById('roles-more');
    // on mobile, roles open 8 at a time (CSS ignores this on desktop)
    var STEP = 8, shown = STEP;

    // mark roles past the first `shown` visible ones, and label the "Show more" button
    var paint = function () {
        var visible = Array.prototype.filter.call(pills, function (p) { return !p.hidden; });
        visible.forEach(function (p, n) { p.classList.toggle('extra', n >= shown); });
        pills.forEach(function (p) { if (p.hidden) p.classList.remove('extra'); });
        var left = visible.length - shown;
        moreBtn.hidden = left <= 0;
        moreBtn.textContent = 'Show ' + Math.min(STEP, left) + ' more roles ↓';
    };
    var collapse = function () { shown = STEP; pillBox.classList.add('collapsed'); paint(); };

    moreBtn.addEventListener('click', function () {
        shown += STEP;
        paint();
    });

    deptBtns.forEach(function (btn) {
        btn.addEventListener('click', function () {
            deptBtns.forEach(function (b) { b.classList.toggle('on', b === btn); });
            pills.forEach(function (p) {
                p.hidden = !(btn.dataset.dept === 'all' || p.dataset.dept === btn.dataset.dept);
            });
            collapse();
        });
    });
    collapse();

    // ---- role pill -> pre-select role in the lead form ----
    var select = document.getElementById('lead-role');
    pills.forEach(function (p) {
        p.addEventListener('click', function () {
            if (select) select.value = p.dataset.role;
        });
    });

    // ---- cost calculator ----
    var range = document.getElementById('c-range');
    if (range) {
        var gbp = function (n) { return '£' + Math.round(n).toLocaleString('en-GB'); };
        var $ = function (id) { return document.getElementById(id); };
        var calc = function () {
            var s = Number(range.value);
            var ni = Math.max(0, s - 5000) * 0.15;
            var pen = Math.max(0, Math.min(s, 50270) - 6240) * 0.03;
            var total = s + ni + pen;
            $('c-salary-big').textContent = gbp(s);
            $('c-salary').textContent = gbp(s);
            $('c-ni').textContent = gbp(ni);
            $('c-pen').textContent = gbp(pen);
            $('c-total').textContent = gbp(total);
            $('c-month').textContent = gbp(total / 12);
        };
        range.addEventListener('input', calc);
        calc();
    }
})();
</script>
@endpush
