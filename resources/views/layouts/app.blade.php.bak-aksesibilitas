<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title', 'Inspektorat Kota Mojokerto')</title>
    <meta name="description" content="@yield('meta_description', 'Website resmi Inspektorat Kota Mojokerto — Zona Integritas menuju wilayah bebas dari korupsi.')">
    <link rel="icon" href="{{ asset('images/logo-mojokerto.png') }}">
    <link rel="stylesheet" href="{{ asset('css/app.css') }}">
    <link rel="stylesheet" href="{{ asset('css/app-extra.css') }}">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="{{ asset('css/produk.css') }}">
<link rel="stylesheet" href="{{ asset('css/mengenal-kartu.css') }}">
<!-- hero-final-head: redesign Hero / Selamat Datang -->
<style>
/* ================= SECTION ================= */
html.hx-js body .ins-hero{
    --hx-r: 28px 140px 28px 28px;
    --hx-h: clamp(380px, 58vh, 580px);
    position: relative !important; overflow: hidden !important; isolation: isolate;
    padding: 0 !important; border-bottom: 0 !important; min-height: 0 !important;
    background: linear-gradient(135deg, #061529 0%, #0B2545 55%, #10305A 100%) !important;
}
html.hx-js body .ins-hero::after{ display: none !important; }

html.hx-js body .ins-hero .ins-hero-inner{
    position: relative !important; z-index: 1;
    display: grid !important;
    grid-template-columns: minmax(0, .95fr) minmax(0, 1.15fr) !important;
    grid-template-rows: auto !important;
    column-gap: clamp(40px, 5vw, 88px) !important;
    align-items: center !important;
    max-width: 1320px !important; margin: 0 auto !important;
    min-height: max(560px, min(calc(100vh - 150px), 800px)) !important;
    padding: clamp(56px, 6vw, 96px) clamp(20px, 5vw, 64px) clamp(84px, 8vw, 112px) !important;
}

/* ================= KOLOM TEKS ================= */
html.hx-js body .ins-hero .ins-hero-inner > div:first-child{
    grid-column: 1 !important; grid-row: 1 !important;
    position: relative; z-index: 2;
    display: block !important; gap: 0 !important;
    max-width: 600px !important; padding: 0 !important; align-self: center !important;
    transform: translate3d(0, var(--hx-ty, 0px), 0);
}
html.hx-js body .ins-hero .ins-hero-inner > div:first-child > *{
    animation: none !important; filter: none !important; text-shadow: none !important;
    opacity: 1 !important; transform: none !important;
    transition: opacity 1s cubic-bezier(.2,.7,.2,1) var(--d, 0s), transform 1.1s cubic-bezier(.2,.7,.2,1) var(--d, 0s) !important;
}

/* Label PORTAL RESMI */
html.hx-js body .ins-hero .ins-hero-inner > div:first-child .ins-breadcrumb{
    display: inline-flex !important; align-items: center; gap: 14px !important;
    margin: 0 0 26px !important;
    font-family: 'IBM Plex Mono', monospace !important; font-size: 12px !important; font-weight: 500 !important;
    letter-spacing: .26em !important; color: #E6C987 !important;
}
html.hx-js body .ins-hero .ins-hero-inner > div:first-child .ins-breadcrumb::before{
    width: 36px !important; height: 1px !important;
    background: linear-gradient(90deg, #C9A96E, #E6C987) !important;
    transform-origin: left; transition: transform 1s cubic-bezier(.2,.7,.2,1) .15s;
}

/* Selamat Datang di + nama instansi (judul utama) */
html.hx-js body .ins-hero .ins-hero-inner > div:first-child .ins-welcome{
    margin: 0 0 28px !important;
    font-family: 'Fraunces', serif !important; font-style: italic;
    font-size: clamp(1.1rem, 1.5vw, 1.35rem) !important; font-weight: 400 !important;
    line-height: 1.3 !important; color: rgba(236,232,222,.82) !important;
}
html.hx-js body .ins-hero .ins-hero-inner > div:first-child .ins-welcome strong{
    display: block; margin-top: .4em;
    font-style: normal; font-weight: 600 !important;
    font-size: clamp(2.6rem, 4.8vw, 4.25rem) !important; line-height: 1.03;
    letter-spacing: -.025em; color: #FFFFFF !important;
}
html.hx-js body .ins-hero .hx-pre{ display: inline-block; transition: opacity 1s ease .3s, transform 1.1s cubic-bezier(.2,.7,.2,1) .3s; }
html.hx-js body .ins-hero .hx-w{
    display: inline-block; overflow: hidden; vertical-align: top;
    padding: 0 .08em .14em 0; margin: 0 -.08em -.14em 0;
}
html.hx-js body .ins-hero .hx-wi{
    display: inline-block;
    transition: transform 1.2s cubic-bezier(.19,1,.22,1) var(--d, 0s), opacity 1s ease var(--d, 0s);
}
html.hx-js body .ins-hero .hx-accent .hx-wi{ font-style: italic; font-weight: 500; color: #E6D3A8; }

/* Tagline (h1) */
html.hx-js body .ins-hero .ins-hero-inner > div:first-child h1{
    position: relative; margin: 0 0 18px !important; padding-left: 18px;
    font-family: 'Plus Jakarta Sans', system-ui, sans-serif !important;
    font-size: clamp(1rem, 1.3vw, 1.18rem) !important; font-weight: 600 !important;
    line-height: 1.55 !important; letter-spacing: .005em !important;
    color: #E9EEF4 !important; max-width: 36ch;
}
html.hx-js body .ins-hero .ins-hero-inner > div:first-child h1::before{
    content: ""; position: absolute; left: 0; top: .25em; bottom: .25em; width: 2px; border-radius: 2px;
    background: linear-gradient(180deg, #E6C987, rgba(201,169,110,.12));
    transform-origin: top; transition: transform 1.1s cubic-bezier(.2,.7,.2,1) calc(var(--d, 0s) + .25s);
}
html.hx-js body .ins-hero .ins-hero-inner > div:first-child h1 em{ color: #E6C987 !important; font-style: normal; }

/* Deskripsi */
html.hx-js body .ins-hero .ins-hero-inner > div:first-child .ins-lead{
    margin: 0 0 34px !important; max-width: 50ch !important;
    font-size: clamp(14.5px, 1.05vw, 16px) !important; line-height: 1.85 !important;
    color: rgba(214,223,234,.78) !important;
}

/* Tombol Lihat Profil Kami */
html.hx-js body .ins-hero .ins-hero-inner > div:first-child .ins-hero-actions{
    display: flex; align-items: center; gap: 22px; flex-wrap: wrap; margin: 0 !important;
}
html.hx-js body .ins-hero .ins-hero-actions .ins-btn-primary{
    display: inline-flex; align-items: center; gap: 14px;
    padding: 9px 9px 9px 26px !important; border-radius: 999px !important;
    border: 1px solid rgba(252,251,249,.9) !important;
    background: linear-gradient(#E6C987, #E6C987) left center / 0% 100% no-repeat, #FCFBF9 !important;
    color: #0B2545 !important; font-size: 14.5px !important; font-weight: 600 !important; letter-spacing: .01em;
    box-shadow: 0 18px 36px -18px rgba(0,0,0,.65);
    transition: background-size .6s cubic-bezier(.2,.7,.2,1), transform .4s cubic-bezier(.2,.7,.2,1),
                box-shadow .4s ease, border-color .4s ease !important;
}
html.hx-js body .ins-hero .hx-arr{
    width: 34px; height: 34px; border-radius: 50%; background: #0B2545;
    display: inline-flex; align-items: center; justify-content: center;
    transition: transform .45s cubic-bezier(.2,.7,.2,1);
}
html.hx-js body .ins-hero .hx-arr svg{ width: 15px; height: 15px; stroke: #E6C987; }
html.hx-js body .ins-hero .ins-hero-actions .ins-btn-primary:hover,
html.hx-js body .ins-hero .ins-hero-actions .ins-btn-primary:focus-visible{
    background-size: 100% 100%, auto !important; border-color: #E6C987 !important;
    transform: translateY(-2px); box-shadow: 0 24px 44px -20px rgba(0,0,0,.75);
}
html.hx-js body .ins-hero .ins-hero-actions .ins-btn-primary:hover .hx-arr,
html.hx-js body .ins-hero .ins-hero-actions .ins-btn-primary:focus-visible .hx-arr{ transform: translateX(4px); }
html.hx-js body .ins-hero .ins-hero-actions .ins-btn-primary:focus-visible{ outline: 2px solid #E6C987; outline-offset: 4px; }

/* ================= FOTO (CAROUSEL) ================= */
html.hx-js body .ins-hero #insHeroCarousel{
    grid-column: 2 !important; grid-row: 1 !important;
    position: relative !important; inset: auto !important;
    width: 100% !important; height: var(--hx-h) !important; z-index: 1 !important;
    border: 0 !important; border-radius: var(--hx-r) !important; overflow: hidden !important;
    background: #0B2545 !important;
    box-shadow: 0 40px 80px -40px rgba(0,0,0,.8) !important;
    clip-path: inset(0 0 0 0 round var(--hx-r));
    transition: clip-path 1.6s cubic-bezier(.77,0,.18,1) .2s;
}
html.hx-js body .ins-hero #insHeroCarousel::before{
    top: auto !important; bottom: 0 !important; left: 0 !important; right: 0 !important;
    height: 46% !important; z-index: 3 !important; pointer-events: none;
    background: linear-gradient(0deg, rgba(6,21,41,.72) 0%, rgba(6,21,41,0) 100%) !important;
}
html.hx-js body .ins-hero #insHeroCarousel .ins-hero-card-media{
    position: absolute !important; inset: 0 !important;
    width: 100% !important; height: 100% !important; aspect-ratio: auto !important; overflow: hidden;
}
html.hx-js body .ins-hero #insHeroCarousel .ins-slides{
    position: absolute !important; left: 0 !important; right: 0 !important;
    top: -6% !important; bottom: -6% !important; inset: auto; width: 100% !important; height: auto !important;
    transform: translate3d(0, var(--hx-py, 0px), 0); will-change: transform;
}
html.hx-js body .ins-hero #insHeroCarousel .ins-slide{
    overflow: hidden; background: #0B2545 !important;
    transition: opacity 1.2s ease !important;
}
html.hx-js body .ins-hero #insHeroCarousel .ins-slide::before{
    content: ""; position: absolute; inset: -40px;
    background-image: var(--hx-src); background-size: cover; background-position: center;
    filter: blur(26px) brightness(.5) saturate(1.1); opacity: 0;
}
html.hx-js body .ins-hero #insHeroCarousel .ins-slide.hx-wide::before{ opacity: 1; }
html.hx-js body .ins-hero #insHeroCarousel .ins-slide img{
    position: relative; z-index: 1;
    object-fit: cover !important; object-position: center 45% !important;
    transform: scale(1.1);
    transition: transform 7s cubic-bezier(.2,.6,.3,1) !important;
}
html.hx-js body .ins-hero #insHeroCarousel .ins-slide.hx-wide img{ object-fit: contain !important; object-position: center !important; }
html.hx-js body .ins-hero #insHeroCarousel .ins-slide.is-active img{ transform: scale(1); }

/* Kontrol carousel */
html.hx-js body .ins-hero #insHeroCarousel .ins-slide-nav{
    top: auto !important; bottom: 22px !important; transform: none !important;
    width: 46px !important; height: 46px !important; z-index: 4 !important;
    background: rgba(255,255,255,.12) !important; border: 1px solid rgba(255,255,255,.38) !important;
    box-shadow: none !important; -webkit-backdrop-filter: blur(10px); backdrop-filter: blur(10px);
    transition: opacity .9s ease 1.5s, background .35s ease, border-color .35s ease, transform .35s cubic-bezier(.2,.7,.2,1) !important;
}
html.hx-js body .ins-hero #insHeroCarousel .ins-slide-prev{ left: auto !important; right: 80px !important; }
html.hx-js body .ins-hero #insHeroCarousel .ins-slide-next{ right: 24px !important; }
html.hx-js body .ins-hero #insHeroCarousel .ins-slide-nav svg{ stroke: #FFFFFF !important; transition: stroke .35s ease, transform .35s cubic-bezier(.2,.7,.2,1); }
html.hx-js body .ins-hero #insHeroCarousel .ins-slide-nav:hover,
html.hx-js body .ins-hero #insHeroCarousel .ins-slide-nav:focus-visible{
    background: #FCFBF9 !important; border-color: #FCFBF9 !important; transform: translateY(-2px) !important;
}
html.hx-js body .ins-hero #insHeroCarousel .ins-slide-nav:hover svg,
html.hx-js body .ins-hero #insHeroCarousel .ins-slide-nav:focus-visible svg{ stroke: #0B2545 !important; }
html.hx-js body .ins-hero #insHeroCarousel .ins-slide-prev:hover svg{ transform: translateX(-2px); }
html.hx-js body .ins-hero #insHeroCarousel .ins-slide-next:hover svg{ transform: translateX(2px); }

html.hx-js body .ins-hero #insHeroCarousel .ins-slide-dots{
    left: 28px !important; bottom: 30px !important; transform: none !important;
    gap: 8px !important; z-index: 4 !important; align-items: center;
    transition: opacity .9s ease 1.5s;
}
html.hx-js body .ins-hero #insHeroCarousel .ins-slide-dot{
    position: relative; width: 40px !important; height: 22px !important; padding: 10px 0 !important;
    border-radius: 2px !important; background: rgba(255,255,255,.32) !important; background-clip: content-box !important;
    transition: width .45s cubic-bezier(.2,.7,.2,1) !important;
}
html.hx-js body .ins-hero #insHeroCarousel .ins-slide-dot::after{
    content: ""; position: absolute; left: 0; top: 10px; width: 0; height: 2px; border-radius: 2px; background: #E6C987;
}
html.hx-js body .ins-hero #insHeroCarousel .ins-slide-dot.is-active{ width: 60px !important; }
html.hx-js body .ins-hero #insHeroCarousel .ins-slide-dot.is-active::after{ animation: hxProg 5s linear forwards; }
html.hx-js body .ins-hero #insHeroCarousel .ins-slide-dot:hover{ background-color: rgba(255,255,255,.6) !important; }

html.hx-js body .ins-hero .hx-count{
    position: absolute; left: 28px; bottom: 58px; z-index: 4;
    font-family: 'IBM Plex Mono', monospace; font-size: 12px; letter-spacing: .2em; color: rgba(255,255,255,.7);
    transition: opacity .9s ease 1.6s;
}
html.hx-js body .ins-hero .hx-count b{ color: #FFFFFF; font-weight: 500; }

/* Bingkai champagne berlapis di belakang foto */
html.hx-js body .ins-hero .hx-frame{
    grid-column: 2; grid-row: 1; align-self: center;
    height: var(--hx-h); position: relative; z-index: 0; pointer-events: none;
    border: 1px solid rgba(201,169,110,.5); border-radius: var(--hx-r);
    translate: 22px 22px;
    transition: translate 1.3s cubic-bezier(.2,.7,.2,1) 1.1s, opacity 1.3s ease 1.1s;
}
html.hx-js body .ins-hero.hx-done .hx-frame{ transition-delay: 0s; }
html.hx-js body .ins-hero .ins-hero-inner:has(#insHeroCarousel:hover) .hx-frame{ translate: 30px 30px; }
html.hx-js body .ins-hero .hx-dots{
    position: absolute; left: -48px; bottom: -36px; width: 124px; height: 84px;
    background-image: radial-gradient(rgba(230,201,135,.38) 1.2px, transparent 1.6px);
    background-size: 14px 14px; animation: hxFloat 12s ease-in-out infinite;
}

/* ================= LATAR & DEKORASI ================= */
html.hx-js body .ins-hero .hx-bg{ position: absolute; inset: 0; z-index: 0; pointer-events: none; overflow: hidden; }
html.hx-js body .ins-hero .hx-bg > span{ position: absolute; transition: opacity 1.8s ease .3s, transform 1.2s cubic-bezier(.2,.7,.2,1); }
html.hx-js body .ins-hero .hx-grid{
    inset: 0;
    background-image: linear-gradient(rgba(255,255,255,.04) 1px, transparent 1px),
                      linear-gradient(90deg, rgba(255,255,255,.04) 1px, transparent 1px);
    background-size: 88px 88px;
    -webkit-mask-image: radial-gradient(ellipse 60% 70% at 25% 45%, #000 0%, transparent 75%);
    mask-image: radial-gradient(ellipse 60% 70% at 25% 45%, #000 0%, transparent 75%);
}
html.hx-js body .ins-hero .hx-glow{
    width: 900px; height: 900px; left: -280px; top: -400px; border-radius: 50%;
    background: radial-gradient(circle, rgba(201,169,110,.16) 0%, rgba(201,169,110,0) 62%);
    animation: hxBreath 14s ease-in-out infinite;
}
html.hx-js body .ins-hero .hx-glow2{
    width: 800px; height: 800px; right: -260px; bottom: -420px; border-radius: 50%;
    background: radial-gradient(circle, rgba(90,140,200,.18) 0%, rgba(90,140,200,0) 60%);
    animation: hxBreath 16s ease-in-out infinite reverse;
}
html.hx-js body .ins-hero .hx-ring{
    width: clamp(280px, 32vw, 520px); aspect-ratio: 1; left: -9%; top: 50%; translate: 0 -50%;
    border: 1px solid rgba(201,169,110,.16); border-radius: 50%;
    transform: translate3d(var(--hx-mx, 0px), var(--hx-my, 0px), 0);
}
html.hx-js body .ins-hero .hx-ring::after{
    content: ""; position: absolute; inset: 12%; border-radius: 50%;
    border: 1px dashed rgba(255,255,255,.07); animation: hxSpin 120s linear infinite;
}
html.hx-js body .ins-hero .hx-gem{
    width: 10px; height: 10px; left: 45%; top: 16%; rotate: 45deg;
    border: 1px solid rgba(230,201,135,.7); animation: hxFloat 10s ease-in-out infinite;
}

/* Isyarat gulir */
html.hx-js body .ins-hero .hx-cue{
    position: absolute; left: 50%; bottom: 20px; translate: -50% 0; z-index: 2;
    display: flex; flex-direction: column; align-items: center; gap: 10px;
    font-family: 'IBM Plex Mono', monospace; font-size: 10.5px; letter-spacing: .3em; text-transform: uppercase;
    color: rgba(230,226,216,.65); text-decoration: none;
    transition: color .3s ease, opacity 1s ease 2s;
}
html.hx-js body .ins-hero .hx-cue i{ display: block; width: 1px; height: 40px; background: rgba(255,255,255,.2); position: relative; overflow: hidden; }
html.hx-js body .ins-hero .hx-cue i::after{
    content: ""; position: absolute; left: 0; top: -40%; width: 1px; height: 40%; background: #E6C987;
    animation: hxCue 2.2s cubic-bezier(.6,0,.4,1) infinite;
}
html.hx-js body .ins-hero .hx-cue:hover{ color: #E6C987; }

@keyframes hxProg{ from{ width: 0; } to{ width: 100%; } }
@keyframes hxFloat{ 0%,100%{ transform: translateY(0); } 50%{ transform: translateY(-10px); } }
@keyframes hxBreath{ 0%,100%{ transform: scale(1); opacity: 1; } 50%{ transform: scale(1.08); opacity: .8; } }
@keyframes hxSpin{ to{ rotate: 360deg; } }
@keyframes hxCue{ to{ top: 100%; } }

/* ================= KEADAAN AWAL (sebelum animasi masuk) ================= */
html.hx-js body .ins-hero:not(.hx-in) .ins-hero-inner > div:first-child > *:not(.ins-welcome){ opacity: 0 !important; transform: translateY(24px) !important; }
html.hx-js body .ins-hero:not(.hx-split) .ins-hero-inner > div:first-child .ins-welcome{ opacity: 0 !important; }
html.hx-js body .ins-hero:not(.hx-in) .ins-hero-inner > div:first-child .ins-breadcrumb::before{ transform: scaleX(0); }
html.hx-js body .ins-hero:not(.hx-in) .ins-hero-inner > div:first-child h1::before{ transform: scaleY(0); }
html.hx-js body .ins-hero:not(.hx-in) .hx-pre{ opacity: 0; transform: translateY(16px); }
html.hx-js body .ins-hero:not(.hx-in) .hx-wi{ transform: translateY(110%); opacity: .2; }
html.hx-js body .ins-hero:not(.hx-in) #insHeroCarousel{ clip-path: inset(100% 0 0 0 round var(--hx-r)); }
html.hx-js body .ins-hero:not(.hx-in) #insHeroCarousel .ins-slide img{ transform: scale(1.25) !important; }
html.hx-js body .ins-hero:not(.hx-in) #insHeroCarousel .ins-slide-nav,
html.hx-js body .ins-hero:not(.hx-in) #insHeroCarousel .ins-slide-dots,
html.hx-js body .ins-hero:not(.hx-in) .hx-count,
html.hx-js body .ins-hero:not(.hx-in) .hx-cue,
html.hx-js body .ins-hero:not(.hx-in) .hx-bg > span{ opacity: 0 !important; }
html.hx-js body .ins-hero:not(.hx-in) .hx-frame{ translate: 0 0; opacity: 0; }

/* ================= RESPONSIF ================= */
@media (max-width: 980px){
    html.hx-js body .ins-hero{ --hx-r: 22px 90px 22px 22px; --hx-h: clamp(300px, 56vw, 460px); }
    html.hx-js body .ins-hero .ins-hero-inner{
        grid-template-columns: minmax(0, 1fr) !important; row-gap: 48px !important;
        min-height: 0 !important; padding: 48px 24px 64px !important;
    }
    html.hx-js body .ins-hero .ins-hero-inner > div:first-child{ max-width: 640px !important; }
    html.hx-js body .ins-hero #insHeroCarousel,
    html.hx-js body .ins-hero .hx-frame{ grid-column: 1 !important; grid-row: 2 !important; }
    html.hx-js body .ins-hero .hx-frame{ translate: 14px 14px; }
    html.hx-js body .ins-hero .hx-dots{ left: -18px; bottom: -28px; }
    html.hx-js body .ins-hero .hx-ring{ left: -35%; top: 24%; }
    html.hx-js body .ins-hero .hx-cue{ display: none; }
}
@media (max-width: 560px){
    html.hx-js body .ins-hero{ --hx-r: 18px 64px 18px 18px; --hx-h: 280px; }
    html.hx-js body .ins-hero .ins-hero-inner{ padding: 40px 20px 56px !important; row-gap: 40px !important; }
    html.hx-js body .ins-hero .ins-hero-inner > div:first-child .ins-welcome strong{ font-size: clamp(2.1rem, 10vw, 2.7rem) !important; }
    html.hx-js body .ins-hero .ins-hero-actions .ins-btn-primary{ width: 100%; justify-content: space-between; }
    html.hx-js body .ins-hero .hx-frame{ translate: 10px 10px; }
    html.hx-js body .ins-hero #insHeroCarousel .ins-slide-nav{ width: 40px !important; height: 40px !important; bottom: 16px !important; }
    html.hx-js body .ins-hero #insHeroCarousel .ins-slide-prev{ right: 66px !important; }
    html.hx-js body .ins-hero #insHeroCarousel .ins-slide-next{ right: 16px !important; }
    html.hx-js body .ins-hero #insHeroCarousel .ins-slide-dots{ left: 18px !important; bottom: 22px !important; }
    html.hx-js body .ins-hero .hx-count{ left: 18px; bottom: 48px; }
}

/* ================= KURANGI GERAK ================= */
@media (prefers-reduced-motion: reduce){
    html.hx-js body .ins-hero *, html.hx-js body .ins-hero *::before, html.hx-js body .ins-hero *::after{
        animation: none !important; transition: none !important;
    }
    html.hx-js body .ins-hero #insHeroCarousel .ins-slide img{ transform: none !important; }
    html.hx-js body .ins-hero #insHeroCarousel .ins-slide-dot.is-active::after{ width: 100% !important; }
}
</style>
<script>
document.documentElement.classList.add('hx-js');
setTimeout(function () {
    var s = document.querySelector('.ins-hero');
    if (s) { s.classList.add('hx-split', 'hx-in'); }
}, 4000);
</script>
</head>
<body>
    <a href="#konten" class="skip-link">Langsung ke konten</a>

<!-- TOPBAR LENGKAP SOSMED & SEARCH (LEBIH BESAR) -->
<div style="background-color: #071a33 !important; color: #cfd9e6 !important; font-size: 14px; border-bottom: 1px solid rgba(255,255,255,0.1); width: 100%;">
    <div class="wrap" style="display: flex; justify-content: space-between; align-items: center; padding-top: 10px; padding-bottom: 10px;">
        
        <!-- Tanggal -->
        <span style="color: #cfd9e6 !important; font-weight: 500;">
            {{ \Carbon\Carbon::now()->locale('id')->translatedFormat('l, j F Y') }}
        </span>

        <!-- Sisi Kanan: Sosmed IG + Search Form + Login -->
        <div style="display: flex; align-items: center; gap: 18px;">
            
            <!-- Ikon Instagram -->
            <a href="https://www.instagram.com/inspektoratkotamr?igsi=MzZoa2puaXZ4aGN2" target="_blank" title="Instagram Inspektorat" style="color: #fff; text-decoration: none; display: flex; align-items: center; transition: opacity 0.2s;" onmouseover="this.style.opacity='0.8'" onmouseout="this.style.opacity='1'">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="2" y="2" width="20" height="20" rx="5" ry="5"></rect>
                    <path d="M16 11.37A4 4 0 1 1 12.63 8 4 4 0 0 1 16 11.37z"></path>
                    <line x1="17.5" y1="6.5" x2="17.51" y2="6.5"></line>
                </svg>
            </a>
            <!-- Ikon Login/Dashboard Admin (otomatis cek status login) -->
        </div>

    </div>
</div>
    <header class="site-header">
        <div class="wrap">
            <a href="{{ url('/') }}" class="brand">
                <img src="{{ asset('images/logo-mojokerto.png') }}" alt="Logo Pemerintah Kota Mojokerto">
                <span class="brand-text">
                    <strong>Inspektorat</strong>
                    <span>Kota Mojokerto</span>
                </span>
            </a>
       <nav class="main-nav" id="mainNav" aria-label="Navigasi utama">
    <a href="{{ url('/') }}" data-nav-exact>Beranda</a>
    <a href="{{ url('/profil') }}">Profil</a>

    <a href="{{ url('/berita') }}">Berita</a>

    <!-- Dropdown Informasi (BARU) -->
    <div class="nav-item">
        <a href="#">
            Informasi
            <svg class="nav-caret" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M6 9l6 6 6-6"/></svg>
        </a>
        <div class="nav-dropdown">
            <a href="{{ url('/informasi/sop') }}">
                <strong>SOP</strong>
                <span>Standar Operasional Prosedur</span>
            </a>
            <a href="{{ url('/informasi/berkala') }}">
                <strong>Informasi Berkala</strong>
                <span>Informasi publik yang wajib disediakan berkala</span>
            </a>
            <a href="{{ url('/informasi/setiap-saat') }}">
                <strong>Informasi Setiap Saat</strong>
                <span>Informasi publik yang tersedia setiap saat</span>
            </a>
            <a href="{{ url('/informasi/ikm') }}">
                <strong>IKM</strong>
                <span>Indeks Kepuasan Masyarakat</span>
            </a>
            <a href="{{ url('/informasi/persepsi-korupsi') }}">
                <strong>Persepsi Korupsi</strong>
                <span>Survei penilaian integritas</span>
            </a>
            <a href="https://sippn.menpan.go.id/" target="_blank" rel="noopener">
                <strong>SIPPN – PANRB</strong>
                <span>Sistem Informasi Pelayanan Publik Nasional</span>
            </a>
        </div>
    </div>

    <a href="{{ url('/layanan/skm') }}">SKM</a> 
    <a href="{{ url('/kontak') }}" class="nav-cta">Kontak Kami</a>
</nav>
            <button type="button" class="nav-toggle" id="navToggle" aria-label="Buka menu navigasi" aria-expanded="false" aria-controls="mainNav">
                <svg class="nav-toggle-open" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M3 6h18M3 12h18M3 18h18"/></svg>
                <svg class="nav-toggle-close" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" style="display:none;"><path d="M6 6l12 12M6 18L18 6"/></svg>
            </button>
        </div>
    </header>

    <main id="konten">
        @yield('content')
    </main>

    @php $situs = \App\Support\SitusInfo::semua(); @endphp
<footer>
        <div class="wrap">
            <div class="footer-grid footer-grid-4">
                <div>
                    <div class="footer-brand">
                        <img src="{{ asset('images/logo-mojokerto.png') }}" alt="Logo Pemerintah Kota Mojokerto">
                        <div>
                            <strong>Inspektorat Kota Mojokerto</strong>
                            <p>Aparat Pengawasan Intern Pemerintah yang mengawal tata kelola pemerintahan Kota Mojokerto agar bersih, akuntabel, dan bebas dari korupsi.</p>
                        </div>
                    </div>
                    @if ($situs['kontak_maps_embed'] !== '')
                    <div class="footer-map">
                        <iframe
                            src="{{ $situs['kontak_maps_embed'] }}"
                            loading="lazy" referrerpolicy="no-referrer-when-downgrade"
                            title="Lokasi Kantor Inspektorat Kota Mojokerto"></iframe>
                    </div>
                    @endif
                </div>

                <div>
                    <h4>Tautan</h4>
                    <ul>
                        <li><a href="{{ url('/profil') }}">Profil Inspektorat</a></li>
                        <li><a href="{{ url('/layanan') }}">Layanan Kami</a></li>
                        <li><a href="{{ url('/berita') }}">Buletin Pengawasan</a></li>
                        <li><a href="{{ url('/skm') }}">Survei Kepuasan Masyarakat</a></li>
                    </ul>
                </div>

                <div>
                    <h4>Kontak</h4>
                    <ul>
                        @if ($situs['kontak_alamat'] !== '')<li>{{ $situs['kontak_alamat'] }}</li>@endif
                        @if ($situs['kontak_email'] !== '')<li>{{ $situs['kontak_email'] }}</li>@endif
                        @if ($situs['kontak_telepon'] !== '')<li>{{ $situs['kontak_telepon'] }}</li>@endif
                    </ul>
                   <div class="footer-social" aria-label="Media sosial">
                        @if ($situs['sosmed_facebook'] !== '')
                        <a href="{{ $situs['sosmed_facebook'] }}" target="_blank" rel="noopener" aria-label="Facebook" title="Facebook">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><path d="M15 4h-2a4 4 0 0 0-4 4v2H7v3h2v7h3v-7h2.5l.5-3H12V8a1 1 0 0 1 1-1h2V4z"/></svg>
                        </a>
                        @endif
                        @if ($situs['sosmed_instagram'] !== '')
                        <a href="{{ $situs['sosmed_instagram'] }}" target="_blank" rel="noopener" aria-label="Instagram" title="Instagram">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="3" y="3" width="18" height="18" rx="5"/><circle cx="12" cy="12" r="4"/><circle cx="17.5" cy="6.5" r="1"/></svg>
                        </a>
                        @endif
                        @if ($situs['sosmed_youtube'] !== '')
                        <a href="{{ $situs['sosmed_youtube'] }}" target="_blank" rel="noopener" aria-label="YouTube" title="YouTube">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"><rect x="2.5" y="6" width="19" height="12" rx="3"/><path d="M10.5 9.5l5 2.5-5 2.5z" fill="currentColor" stroke="none"/></svg>
                        </a>
                        @endif
                    </div>
                </div>

                @if ($situs['kontak_jam_layanan'] !== '')
                <div class="footer-hours">
                    <strong>Jam Layanan</strong>
                    {!! nl2br(e($situs['kontak_jam_layanan'])) !!}
                </div>
                @endif
            </div>
            <div class="footer-bottom">
                <span><a href="{{ auth()->check() ? url('/admin') : url('/admin/login') }}" style="color:inherit;text-decoration:none;cursor:default">&copy;</a> {{ date('Y') }} Inspektorat Kota Mojokerto. Zona Integritas — Tolak Gratifikasi.</span>
                <span>Bagian dari <a href="https://mojokertokota.go.id" target="_blank" rel="noopener" style="color: inherit; text-decoration: underline; text-underline-offset: 3px;">Pemerintah Kota Mojokerto</a></span>
            </div>
        </div>
    </footer>
    <script>
    (function () {
        var toggle = document.getElementById('navToggle');
        var nav = document.getElementById('mainNav');
        if (!toggle || !nav) return;

        var openIcon = toggle.querySelector('.nav-toggle-open');
        var closeIcon = toggle.querySelector('.nav-toggle-close');

        toggle.addEventListener('click', function () {
            var isOpen = nav.classList.toggle('nav-open');
            toggle.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
            openIcon.style.display = isOpen ? 'none' : 'block';
            closeIcon.style.display = isOpen ? 'block' : 'none';
        });

        // Tutup menu otomatis kalau salah satu link diklik.
        nav.querySelectorAll('a').forEach(function (link) {
            link.addEventListener('click', function () {
                nav.classList.remove('nav-open');
                toggle.setAttribute('aria-expanded', 'false');
                openIcon.style.display = 'block';
                closeIcon.style.display = 'none';
            });
        });
    })();
    </script>
<!-- nav-now-marker: penanda menu aktif -->
<style>
    a.nav-now, button.nav-now {
        color: #d4a72c !important;
        text-decoration: underline;
        text-decoration-thickness: 2px;
        text-underline-offset: 8px;
    }
    a.nav-now-child {
        box-shadow: inset 3px 0 0 #d4a72c;
        background: rgba(212, 167, 44, 0.12);
    }
</style>
<script>
(function () {
    function norm(p) { return p.replace(/\/+$/, '') || '/'; }
    function dropdownOf(a) {
        for (var el = a.parentElement; el && el.tagName !== 'HEADER' && el.tagName !== 'NAV' && el !== document.body; el = el.parentElement) {
            if (getComputedStyle(el).position === 'absolute') { return el; }
        }
        var li = a.closest('li');
        var pli = li && li.parentElement ? li.parentElement.closest('li') : null;
        return pli ? li.parentElement : null;
    }
    var here = norm(location.pathname);
    document.querySelectorAll('header a[href], nav a[href]').forEach(function (a) {
        var raw = a.getAttribute('href');
        if (!raw || raw.charAt(0) === '#' || a.origin !== location.origin) { return; }
        if (a.querySelector('img')) { return; }
        var p = norm(a.pathname);
        var match = (p === here) || (p !== '/' && !a.hasAttribute('data-nav-exact') && here.indexOf(p + '/') === 0);
        if (!match) { return; }
        var dd = dropdownOf(a);
        if (dd) {
            a.classList.add('nav-now-child');
            var host = dd.parentElement;
            var toggle = host ? host.querySelector('a, button') : null;
            if (toggle && !dd.contains(toggle)) { toggle.classList.add('nav-now'); }
        } else {
            a.classList.add('nav-now');
        }
    });
})();
</script>
<!-- nav-cta-padding: jarak tombol Kontak Kami -->
<style>
    nav a.nav-cta {
        padding-left: 22px !important;
        padding-right: 22px !important;
    }
    nav a.nav-cta.nav-now {
        text-decoration: none;
    }
</style>
<!-- nav-modern-v2: navbar modern (tahap B) -->
<style>
/* Header: transisi dan keadaan saat di-scroll */
.site-header{ transition: background .35s ease, box-shadow .35s ease, border-color .35s ease; }
.site-header::after{
    content: ""; position: absolute; left: 0; right: 0; bottom: -1px; height: 1px; pointer-events: none;
    background: linear-gradient(90deg, transparent, rgba(217,192,138,.55), transparent);
    opacity: 0; transition: opacity .35s ease;
}
.site-header .wrap{ transition: padding .3s ease; }
.site-header .brand{ transition: transform .3s ease; transform-origin: left center; }
.site-header.is-scrolled{ background: rgba(6,24,46,.97); box-shadow: 0 12px 30px -16px rgba(0,0,0,.65); }
.site-header.is-scrolled::after{ opacity: 1; }
.site-header.is-scrolled .wrap{ padding-top: 9px; padding-bottom: 9px; }
.site-header.is-scrolled .brand{ transform: scale(.92); }

/* Penanda menu aktif: champagne, bukan kuning terang */
.site-header .main-nav a.nav-now,
.site-header .main-nav button.nav-now{ color: #e6c987 !important; text-decoration: none; }
.site-header .main-nav a.nav-now-child{ box-shadow: inset 3px 0 0 #d9bf84; background: rgba(217,191,132,.16); }

.nav-caret{ transition: transform .3s ease; }

/* Desktop */
@media (min-width: 981px){
    .site-header .main-nav > a:not(.nav-cta),
    .site-header .main-nav .nav-item > a{ transition: color .3s ease; }
    .site-header .main-nav > a:not(.nav-cta):hover,
    .site-header .main-nav .nav-item:hover > a,
    .site-header .main-nav .nav-item:focus-within > a{ color: #ecd8a8; }

    .site-header .main-nav > a:not(.nav-cta)::after,
    .site-header .main-nav .nav-item > a::after{
        height: 2px; border-radius: 2px;
        background: linear-gradient(90deg, #c9a227, #e6c987);
        transition: width .35s cubic-bezier(.2,.7,.2,1);
    }
    .site-header .main-nav .nav-item:hover > a::after,
    .site-header .main-nav .nav-item:focus-within > a::after{ width: 100%; }
    .site-header .main-nav > a.nav-now::after,
    .site-header .main-nav .nav-item > a.nav-now::after{ width: 100%; }
    .site-header .main-nav a.nav-cta::after{ display: none; }

    .site-header .main-nav a.nav-cta{
        transition: background .3s ease, color .3s ease, border-color .3s ease, transform .3s ease, box-shadow .3s ease;
    }
    .site-header .main-nav a.nav-cta:hover{
        background: #e3c785; border-color: #e3c785; transform: translateY(-1px);
        box-shadow: 0 10px 20px -12px rgba(227,199,133,.8);
    }

    /* Dropdown Profil / Informasi */
    .site-header .nav-item .nav-dropdown{
        display: block; opacity: 0; visibility: hidden; pointer-events: none; translate: 0 10px;
        transition: opacity .28s ease, visibility .28s ease, translate .28s cubic-bezier(.2,.7,.2,1);
        border: 1px solid rgba(197,160,89,.38); border-radius: 14px;
        box-shadow: 0 24px 48px -20px rgba(6,24,46,.6);
    }
    .site-header .nav-item:hover .nav-dropdown,
    .site-header .nav-item:focus-within .nav-dropdown{
        opacity: 1; visibility: visible; pointer-events: auto; translate: 0 0;
    }
    .site-header .nav-dropdown::before{ content: ""; position: absolute; left: 0; right: 0; top: -16px; height: 16px; }
    .site-header .nav-dropdown a{ border-radius: 10px; transition: background .25s ease, translate .25s ease; }
    .site-header .nav-dropdown a:hover,
    .site-header .nav-dropdown a:focus-visible{ background: rgba(197,160,89,.14); translate: 3px 0; }
}

/* Mobile / tablet */
@media (max-width: 980px){
    .site-header .main-nav.nav-open{ animation: navMobileIn .28s ease; }
    .site-header .main-nav a.nav-now:not(.nav-cta){ background: rgba(217,191,132,.10); box-shadow: inset 3px 0 0 #d9bf84; }
    .nav-toggle{ border-radius: 10px; transition: background .25s ease; }
    .nav-toggle:hover, .nav-toggle:focus-visible{ background: rgba(255,255,255,.08); }
}
@keyframes navMobileIn{ from{ opacity: 0; translate: 0 -8px; } to{ opacity: 1; translate: 0 0; } }

@media (prefers-reduced-motion: reduce){
    .site-header, .site-header *, .site-header *::before, .site-header *::after{
        transition: none !important; animation: none !important;
    }
}
</style>
<script>
(function () {
    var h = document.querySelector('.site-header');
    if (!h) return;
    var on = false;
    function update() {
        var s = window.scrollY > 12;
        if (s !== on) { on = s; h.classList.toggle('is-scrolled', s); }
    }
    update();
    window.addEventListener('scroll', update, { passive: true });
})();
</script>
<!-- layanan-final: finishing visual section Layanan (gabungan) -->
<style>
/* Warna dasar */
.lyn-sec{ background: #FCFBF9 !important; }
.lyn-sec::before, .lyn-sec::after{ opacity: .35 !important; }
.lyn-sec .lyn-deco{ opacity: .35 !important; }
.lyn-sec .lyn-eyebrow{ color: #B08D57 !important; }

/* Kartu */
.lyn-sec .lyn-card{
    background: #FFFFFF !important;
    border-color: #EEEAE4 !important;
    box-shadow: 0 1px 2px rgba(15,35,64,.025);
    transition: transform .4s cubic-bezier(.2,.7,.2,1), box-shadow .4s ease, border-color .4s ease;
}
.lyn-sec .lyn-foot{ border-top-color: #F2EFEA !important; }
.lyn-sec .lyn-badge{ background: #FBF8F2 !important; border-color: #EADFC8 !important; color: #A88A56 !important; }

/* Transisi elemen */
.lyn-sec .lyn-ico{ transition: transform .4s cubic-bezier(.2,.7,.2,1), box-shadow .4s ease; }
.lyn-sec .lyn-circle{ transition: background-color .3s ease, border-color .3s ease, color .3s ease; }
.lyn-sec .lyn-go-svg{ transition: transform .3s cubic-bezier(.2,.7,.2,1); }

/* Hover (hanya perangkat dengan mouse) */
@media (hover: hover){
    .lyn-sec .lyn-card:hover{
        transform: translateY(-4px);
        border-color: #E3D4B3 !important;
        box-shadow: 0 22px 44px -28px rgba(15,35,64,.32), 0 2px 6px rgba(15,35,64,.04);
    }
    .lyn-sec .lyn-card:hover .lyn-ico{
        transform: translateY(-2px) scale(1.04);
        box-shadow: 0 0 0 4px rgba(201,169,110,.16), 0 10px 18px -10px rgba(15,35,64,.45);
    }
    /* Baris "Buka layanan" tetap putih */
    .lyn-sec .lyn-card:hover .lyn-row{
        background: transparent !important; background-image: none !important; box-shadow: none !important;
    }
    .lyn-sec .lyn-card:hover .lyn-row::before,
    .lyn-sec .lyn-card:hover .lyn-row::after{ background: transparent !important; background-image: none !important; }
    .lyn-sec .lyn-card:hover .lyn-label{ color: #0F2340 !important; }
    /* Hanya lingkaran panah yang terisi navy */
    .lyn-sec .lyn-card:hover .lyn-circle{
        background: #0F2340 !important; border-color: #0F2340 !important; color: #E6C987 !important;
    }
    .lyn-sec .lyn-card:hover .lyn-go-svg{ transform: translateX(2px); }
}
.lyn-sec .lyn-card:focus-within{ border-color: #E3D4B3 !important; }

/* Responsif */
@media (max-width: 1100px){
    .lyn-grid.lyn-is-grid{ grid-template-columns: repeat(2, minmax(0, 1fr)) !important; }
}
@media (max-width: 640px){
    .lyn-grid.lyn-is-grid{ grid-template-columns: minmax(0, 1fr) !important; }
}
@media (prefers-reduced-motion: reduce){
    .lyn-sec, .lyn-sec *{ transition: none !important; animation: none !important; }
    .lyn-sec .lyn-card:hover, .lyn-sec .lyn-card:hover .lyn-ico, .lyn-sec .lyn-card:hover .lyn-go-svg{ transform: none !important; }
}
</style>
<script>
(function () {
    var head = null, hs = document.querySelectorAll('h1,h2,h3');
    for (var i = 0; i < hs.length; i++) {
        if (/layanan\s+yang\s+kami\s+sediakan/i.test(hs[i].textContent)) { head = hs[i]; break; }
    }
    if (!head) return;
    var sec = head.closest('section');
    if (!sec) return;

    function px(v) { return parseFloat(v) || 0; }
    function bordered(el) {
        var cs = getComputedStyle(el);
        return px(cs.borderTopWidth) > 0 && px(cs.borderLeftWidth) > 0 && px(cs.borderRightWidth) > 0;
    }
    function hasBg(el) {
        var b = getComputedStyle(el).backgroundColor;
        return b && b !== 'transparent' && b !== 'rgba(0, 0, 0, 0)';
    }

    var labels = [], w = document.createTreeWalker(sec, NodeFilter.SHOW_TEXT, null), n;
    while ((n = w.nextNode())) {
        if (/^\s*buka\s+layanan\s*$/i.test(n.nodeValue) && n.parentElement) labels.push(n.parentElement);
    }
    if (!labels.length) return;

    var cards = [];
    labels.forEach(function (lab) {
        var card = lab;
        while (card && card !== sec && !(bordered(card) && card.offsetHeight > 150)) card = card.parentElement;
        if (!card || card === sec) return;
        card.classList.add('lyn-card');
        cards.push(card);
        lab.classList.add('lyn-label');

        // Baris tombol: semua pembungkus dari label sampai sebelum kartu
        var top = lab;
        for (var el = lab; el && el !== card; el = el.parentElement) { el.classList.add('lyn-row'); top = el; }
        if (px(getComputedStyle(top).borderTopWidth) > 0) top.classList.add('lyn-foot');

        // Lingkaran panah
        top.querySelectorAll('svg').forEach(function (svg) {
            svg.classList.add('lyn-go-svg');
            for (var c = svg.parentElement; c && card.contains(c); c = c.parentElement) {
                var wd = c.offsetWidth, ht = c.offsetHeight;
                if (wd >= 24 && wd <= 64 && Math.abs(wd - ht) <= 4) {
                    c.classList.remove('lyn-row');
                    c.classList.add('lyn-circle');
                    break;
                }
                if (wd > 64) break;
            }
        });

        // Badge "EKSTERNAL"
        card.querySelectorAll('*').forEach(function (b) {
            if (b.children.length === 0 && /^\s*eksternal\s*$/i.test(b.textContent)) b.classList.add('lyn-badge');
        });

        // Ikon kartu (bukan panah, bukan badge)
        var gs = card.querySelectorAll('svg, img');
        for (var k = 0; k < gs.length; k++) {
            if (top.contains(gs[k]) || gs[k].closest('.lyn-badge')) continue;
            var p = gs[k].parentElement;
            var box = p && p !== card && hasBg(p) ? p : gs[k];
            box.classList.add('lyn-ico');
            break;
        }
    });
    if (!cards.length) return;
    sec.classList.add('lyn-sec');

    // Grid pembungkus kartu
    var g = cards[0].parentElement;
    while (g && g !== sec && !cards.every(function (c) { return g.contains(c); })) g = g.parentElement;
    if (g && g !== sec) {
        g.classList.add('lyn-grid');
        if (getComputedStyle(g).display === 'grid') g.classList.add('lyn-is-grid');
    }

    // Label "PRODUK & LAYANAN" dan dekorasi lingkaran
    var all = sec.querySelectorAll('*'), eb = null;
    for (var m = 0; m < all.length; m++) {
        var el2 = all[m];
        if (/^\s*produk\s*&\s*layanan\s*$/i.test(el2.textContent)) eb = el2;
        if (!el2.closest('.lyn-card') && el2.textContent.trim() === '') {
            var cs = getComputedStyle(el2);
            if ((cs.position === 'absolute' || cs.position === 'fixed') && el2.offsetWidth > 200) el2.classList.add('lyn-deco');
        }
    }
    if (eb) eb.classList.add('lyn-eyebrow');
})();
</script>
<!-- mengenal-final: redesign section Mengenal Kami -->
<style>
/* ===== Section ===== */
.mk-sec{
    position: relative; overflow: hidden;
    background: linear-gradient(180deg, #FFFFFF 0%, #FCFBF9 100%) !important;
    padding-top: clamp(72px, 9vw, 124px) !important;
    padding-bottom: clamp(72px, 9vw, 124px) !important;
}
.mk-grid.mk-2col{
    display: grid !important;
    grid-template-columns: minmax(0, 5fr) minmax(0, 7fr) !important;
    column-gap: clamp(40px, 6vw, 104px) !important;
    align-items: center !important;
}
.mk-left{ position: relative; isolation: isolate; }
.mk-right{ position: relative; }
.mk-grid.mk-2col .mk-right{ padding-left: clamp(28px, 3.5vw, 56px); }

/* ===== Tipografi ===== */
.mk-sec .mk-eyebrow{ color: #0F2340 !important; letter-spacing: .22em; }
.mk-sec .mk-head{
    font-size: clamp(2.1rem, 3.4vw, 3.25rem) !important;
    line-height: 1.12 !important; letter-spacing: -.015em; color: #0F2340 !important;
    margin-top: .55em !important;
}
.mk-w{
    display: inline-block; overflow: hidden; vertical-align: top;
    padding: 0 .1em .16em 0; margin: 0 -.1em -.16em 0;
}
.mk-wi{ display: inline-block; }
.mk-accent{ position: relative; }
.mk-accent .mk-wi{ font-style: italic; color: #9C7A45; }
.mk-accent::after{
    content: ""; position: absolute; left: 0; right: .12em; bottom: .1em; height: 2px; border-radius: 2px;
    background: linear-gradient(90deg, #C9A96E, rgba(230,211,168,.4));
}
.mk-sec .mk-right p{
    color: #4A5565 !important; font-size: 1.04rem; line-height: 1.9 !important; max-width: 62ch;
}
.mk-lead{
    display: block; font-family: var(--mk-serif, Georgia, serif);
    font-size: clamp(1.18rem, 1.55vw, 1.42rem); line-height: 1.55; font-weight: 500;
    color: #0F2340; letter-spacing: -.005em; margin-bottom: 1.05rem;
}
.mk-rest{ display: block; }

/* ===== Garis vertikal ===== */
.mk-vline{
    position: absolute; left: 0; top: 6px; bottom: 6px; width: 1px; pointer-events: none;
    background: linear-gradient(180deg, rgba(201,169,110,.85), rgba(201,169,110,.12));
    transform-origin: top;
}
.mk-grid:not(.mk-2col) .mk-vline{ display: none; }

/* ===== CTA ===== */
.mk-cta{
    display: inline-flex !important; align-items: center; gap: .6em;
    margin-top: 1.7rem; padding: .78em 1.45em !important;
    border: 1px solid rgba(15,35,64,.85) !important; border-radius: 999px !important;
    background: transparent; color: #0F2340 !important; text-decoration: none !important;
    background-image: none !important; font-weight: 600;
    transition: background-color .35s ease, color .35s ease, transform .35s ease, box-shadow .35s ease;
}
.mk-cta.mk-cta-noafter::after{ display: none !important; }
.mk-arrow{ display: inline-block; transition: transform .35s cubic-bezier(.2,.7,.2,1), color .35s ease; }
.mk-cta:hover, .mk-cta:focus-visible{
    background: #0F2340 !important; color: #FCFBF9 !important; transform: translateY(-1px);
    box-shadow: 0 14px 26px -16px rgba(15,35,64,.55);
}
.mk-cta:hover .mk-arrow, .mk-cta:focus-visible .mk-arrow{ transform: translateX(4px); color: #E6C987; }

/* ===== Dekorasi ===== */
.mk-deco{ position: absolute; inset: 0; pointer-events: none; z-index: -1; }
.mk-ring{
    position: absolute; width: clamp(180px, 22vw, 300px); aspect-ratio: 1; border-radius: 50%;
    border: 1px solid rgba(201,169,110,.32); left: -16%; top: 50%; translate: 0 -50%;
    animation: mkFloat 12s ease-in-out infinite;
}
.mk-ring::after{ content: ""; position: absolute; inset: 15%; border-radius: 50%; border: 1px dashed rgba(15,35,64,.08); }
.mk-gem{
    position: absolute; width: 9px; height: 9px; border: 1px solid #C9A96E; rotate: 45deg;
    right: 16%; top: -4px; animation: mkFloat 10s ease-in-out infinite;
}
.mk-dots{
    position: absolute; right: 8%; bottom: -26px; width: 84px; height: 56px;
    background-image: radial-gradient(rgba(15,35,64,.16) 1.2px, transparent 1.5px);
    background-size: 14px 14px; animation: mkFloat 14s ease-in-out infinite reverse;
}
@keyframes mkFloat{ 0%,100%{ transform: translateY(0); } 50%{ transform: translateY(-8px); } }

/* ===== Animasi masuk (hanya aktif bila JS jalan) ===== */
.mk-ready .mk-rv{
    opacity: 0; transform: translateY(18px);
    transition: opacity .9s cubic-bezier(.2,.7,.2,1) var(--d, 0s), transform .9s cubic-bezier(.2,.7,.2,1) var(--d, 0s);
}
.mk-ready .mk-wi{ transform: translateY(108%); transition: transform 1s cubic-bezier(.2,.75,.15,1) var(--d, 0s); }
.mk-ready .mk-accent::after{ transform: scaleX(0); transform-origin: left; transition: transform .9s ease var(--ad, .9s); }
.mk-ready .mk-eyebrow::before{ transform: scaleX(0); transform-origin: left; transition: transform .8s ease .05s; }
.mk-ready .mk-vline{ transform: scaleY(0); transition: transform 1.3s cubic-bezier(.2,.7,.2,1) .35s; }
.mk-ready .mk-deco{ opacity: 0; transition: opacity 1.6s ease .3s; }

.mk-in .mk-rv{ opacity: 1; transform: none; }
.mk-in .mk-wi{ transform: none; }
.mk-in .mk-accent::after{ transform: scaleX(1); }
.mk-in .mk-eyebrow::before{ transform: scaleX(1); }
.mk-in .mk-vline{ transform: scaleY(1); }
.mk-in .mk-deco{ opacity: 1; }

/* ===== Responsif ===== */
@media (max-width: 900px){
    .mk-grid.mk-2col{ grid-template-columns: minmax(0, 1fr) !important; row-gap: 28px !important; }
    .mk-grid.mk-2col .mk-right{ padding-left: 0; }
    .mk-vline{ display: none; }
    .mk-ring{ width: 180px; left: -30%; }
    .mk-dots{ bottom: -14px; }
}
@media (max-width: 560px){
    .mk-sec .mk-head{ font-size: clamp(1.85rem, 8vw, 2.2rem) !important; }
    .mk-lead{ font-size: 1.12rem; }
    .mk-sec .mk-right p{ font-size: 1rem; }
}
@media (prefers-reduced-motion: reduce){
    .mk-sec, .mk-sec *, .mk-sec *::before, .mk-sec *::after{ transition: none !important; animation: none !important; }
    .mk-ready .mk-rv, .mk-ready .mk-wi, .mk-ready .mk-vline, .mk-ready .mk-deco,
    .mk-ready .mk-accent::after, .mk-ready .mk-eyebrow::before{ opacity: 1 !important; transform: none !important; }
}
</style>
<script>
(function () {
    // Cari label "MENGENAL KAMI"
    var eb = null, w = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT, null), n;
    while ((n = w.nextNode())) {
        if (/^\s*mengenal\s+kami\s*$/i.test(n.nodeValue) && n.parentElement && n.parentElement.closest('section')) { eb = n.parentElement; break; }
    }
    if (!eb) return;
    var sec = eb.closest('section');
    if (!sec || sec.classList.contains('mk-sec')) return;
    var head = sec.querySelector('h1, h2, h3');
    if (!head) return;
    var ps = Array.prototype.filter.call(sec.querySelectorAll('p'), function (p) {
        return !head.contains(p) && p.textContent.trim().length > 60;
    });
    if (!ps.length) return;

    sec.classList.add('mk-sec');
    eb.classList.add('mk-eyebrow');
    head.classList.add('mk-head');
    sec.style.setProperty('--mk-serif', getComputedStyle(head).fontFamily);

    // Kolom kiri/kanan
    var grid = head.parentElement;
    while (grid && grid !== sec && !grid.contains(ps[0])) grid = grid.parentElement;
    var left = head, right = ps[0];
    while (left.parentElement && left.parentElement !== grid) left = left.parentElement;
    while (right.parentElement && right.parentElement !== grid) right = right.parentElement;
    if (grid && left !== right) {
        grid.classList.add('mk-grid');
        left.classList.add('mk-left');
        right.classList.add('mk-right');
        if (grid.children.length === 2) grid.classList.add('mk-2col');
    }

    // Judul: pecah per kata
    function split(node) {
        Array.prototype.slice.call(node.childNodes).forEach(function (ch) {
            if (ch.nodeType === 3) {
                var frag = document.createDocumentFragment();
                ch.nodeValue.split(/(\s+)/).forEach(function (part) {
                    if (!part) return;
                    if (/^\s+$/.test(part)) { frag.appendChild(document.createTextNode(part)); return; }
                    var o = document.createElement('span'), i = document.createElement('span');
                    o.className = 'mk-w'; i.className = 'mk-wi'; i.textContent = part;
                    o.appendChild(i); frag.appendChild(o);
                });
                ch.parentNode.replaceChild(frag, ch);
            } else if (ch.nodeType === 1 && ch.tagName !== 'BR') { split(ch); }
        });
    }
    split(head);
    var words = head.querySelectorAll('.mk-wi');
    var d = 0.2;
    words.forEach(function (wi, idx) { wi.style.setProperty('--d', (d + idx * 0.07).toFixed(2) + 's'); });
    if (words.length > 1) {
        var lastW = words[words.length - 1].parentElement;
        lastW.classList.add('mk-accent');
        lastW.style.setProperty('--ad', (d + words.length * 0.07 + 0.25).toFixed(2) + 's');
    }
    var t0 = d + words.length * 0.07;

    // Paragraf pertama: kalimat pertama jadi lead
    var p1 = ps[0], tn = p1.firstChild;
    while (tn && tn.nodeType === 3 && !tn.nodeValue.trim()) tn = tn.nextSibling;
    var lead = null;
    if (tn && tn.nodeType === 3) {
        var m = tn.nodeValue.match(/^(\s*[\s\S]*?[.!?])(\s+)/);
        if (m && m[1].trim().length > 30 && (tn.nodeValue.length - m[0].length) > 20) {
            lead = document.createElement('span');
            lead.className = 'mk-lead mk-rv';
            lead.textContent = m[1].trim();
            tn.nodeValue = tn.nodeValue.slice(m[0].length);
            p1.insertBefore(lead, tn);
            var rest = document.createElement('span');
            rest.className = 'mk-rest mk-rv';
            while (lead.nextSibling) rest.appendChild(lead.nextSibling);
            p1.appendChild(rest);
        }
    }

    // Urutan animasi
    var seq = [];
    eb.classList.add('mk-rv'); eb.style.setProperty('--d', '0s');
    if (lead) { seq.push(lead, p1.querySelector('.mk-rest')); } else { seq.push(p1); }
    ps.slice(1).forEach(function (p) { seq.push(p); });

    // CTA ke halaman Profil
    var cta = sec.querySelector('a[href*="profil"]');
    if (cta) {
        cta.classList.add('mk-cta');
        var ac = getComputedStyle(cta, '::after').content;
        if (!ac || ac === 'none' || ac === '""' || ac === "''") cta.classList.add('mk-cta-noafter');
        var last = cta.lastChild;
        if (last && last.nodeType === 3 && /â†’\s*$/.test(last.nodeValue)) {
            last.nodeValue = last.nodeValue.replace(/\s*â†’\s*$/, ' ');
            var ar = document.createElement('span'); ar.className = 'mk-arrow'; ar.textContent = 'â†’';
            cta.appendChild(ar);
        }
        seq.push(cta);
    }
    seq.forEach(function (el, idx) {
        if (!el) return;
        el.classList.add('mk-rv');
        el.style.setProperty('--d', (t0 * 0.6 + 0.15 + idx * 0.14).toFixed(2) + 's');
    });

    // Garis vertikal + dekorasi
    var host = sec.querySelector('.mk-right');
    if (host) {
        var vl = document.createElement('span'); vl.className = 'mk-vline'; vl.setAttribute('aria-hidden', 'true');
        host.insertBefore(vl, host.firstChild);
    }
    var lhost = sec.querySelector('.mk-left') || head.parentElement;
    lhost.classList.add('mk-left');
    var deco = document.createElement('div');
    deco.className = 'mk-deco'; deco.setAttribute('aria-hidden', 'true');
    deco.innerHTML = '<span class="mk-ring"></span><span class="mk-gem"></span><span class="mk-dots"></span>';
    lhost.insertBefore(deco, lhost.firstChild);

    // Picu animasi saat terlihat
    sec.classList.add('mk-ready');
    if (!('IntersectionObserver' in window)) { sec.classList.add('mk-in'); return; }
    var io = new IntersectionObserver(function (entries) {
        entries.forEach(function (en) {
            if (en.isIntersecting) { sec.classList.add('mk-in'); io.disconnect(); }
        });
    }, { threshold: 0.2, rootMargin: '0px 0px -8% 0px' });
    io.observe(sec);
})();
</script>
<!-- hero-final-body: script Hero / Selamat Datang -->
<script>
(function () {
    var sec = document.querySelector('section.ins-hero');
    if (!sec || sec.getAttribute('data-hx')) return;
    sec.setAttribute('data-hx', '1');
    var inner = sec.querySelector('.ins-hero-inner');
    var card = document.getElementById('insHeroCarousel');
    if (!inner || !card) { sec.classList.add('hx-split', 'hx-in'); return; }
    var text = inner.firstElementChild;
    var reduce = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;

    // Latar dan dekorasi
    var bg = document.createElement('div');
    bg.className = 'hx-bg'; bg.setAttribute('aria-hidden', 'true');
    bg.innerHTML = '<span class="hx-grid"></span><span class="hx-glow"></span><span class="hx-glow2"></span><span class="hx-ring"></span><span class="hx-gem"></span>';
    sec.insertBefore(bg, sec.firstChild);

    // Bingkai berlapis di belakang foto
    var frame = document.createElement('div');
    frame.className = 'hx-frame'; frame.setAttribute('aria-hidden', 'true');
    frame.innerHTML = '<span class="hx-dots"></span>';
    inner.insertBefore(frame, card);

    // Judul utama: "Selamat Datang di" + nama instansi per kata
    function split(node) {
        Array.prototype.slice.call(node.childNodes).forEach(function (ch) {
            if (ch.nodeType === 3) {
                var frag = document.createDocumentFragment();
                ch.nodeValue.split(/(\s+)/).forEach(function (part) {
                    if (!part) return;
                    if (/^\s+$/.test(part)) { frag.appendChild(document.createTextNode(part)); return; }
                    var o = document.createElement('span'), i = document.createElement('span');
                    o.className = 'hx-w'; i.className = 'hx-wi'; i.textContent = part;
                    o.appendChild(i); frag.appendChild(o);
                });
                ch.parentNode.replaceChild(frag, ch);
            } else if (ch.nodeType === 1 && ch.tagName !== 'BR') { split(ch); }
        });
    }
    var titleEnd = 0.6;
    var wel = text ? text.querySelector('.ins-welcome') : null;
    if (wel) {
        Array.prototype.slice.call(wel.childNodes).forEach(function (ch) {
            if (ch.nodeType === 3 && ch.nodeValue.trim()) {
                var s = document.createElement('span'); s.className = 'hx-pre'; s.textContent = ch.nodeValue;
                wel.replaceChild(s, ch);
            }
        });
        var strong = wel.querySelector('strong');
        if (strong) {
            split(strong);
            var ws = strong.querySelectorAll('.hx-wi');
            ws.forEach(function (w, i) { w.style.setProperty('--d', (0.5 + i * 0.1).toFixed(2) + 's'); });
            if (ws.length > 1) ws[ws.length - 1].parentElement.classList.add('hx-accent');
            titleEnd = 0.5 + ws.length * 0.1;
        }
    }
    sec.classList.add('hx-split');

    // Urutan muncul elemen teks
    function setD(sel, v) { var el = text ? text.querySelector(sel) : null; if (el) el.style.setProperty('--d', v.toFixed(2) + 's'); }
    setD('.ins-breadcrumb', 0.1);
    setD('h1', titleEnd + 0.05);
    setD('.ins-lead', titleEnd + 0.2);
    setD('.ins-hero-actions', titleEnd + 0.35);

    // Panah pada tombol Profil
    var btn = text ? text.querySelector('.ins-btn-primary') : null;
    if (btn && !btn.querySelector('.hx-arr')) {
        var a = document.createElement('span');
        a.className = 'hx-arr'; a.setAttribute('aria-hidden', 'true');
        a.innerHTML = '<svg viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14M13 6l6 6-6 6"/></svg>';
        btn.appendChild(a);
    }

    // Nomor slide (01 / 02) mengikuti carousel yang sudah ada
    var media = card.querySelector('.ins-hero-card-media') || card;
    var slides = card.querySelectorAll('.ins-slide');
    var cnt = document.createElement('span');
    cnt.className = 'hx-count'; cnt.setAttribute('aria-hidden', 'true');
    media.appendChild(cnt);
    function pad(n) { return (n < 10 ? '0' : '') + n; }
    function upd() {
        var idx = 0;
        slides.forEach(function (s, k) { if (s.classList.contains('is-active')) idx = k; });
        cnt.innerHTML = '<b>' + pad(idx + 1) + '</b> / ' + pad(slides.length);
    }
    upd();
    if ('MutationObserver' in window) {
        var mo = new MutationObserver(upd);
        slides.forEach(function (s) { mo.observe(s, { attributes: true, attributeFilter: ['class'] }); });
    }

    // Foto lebar (foto bersama) ditampilkan utuh dengan latar blur, agar tidak ada orang yang terpotong
    function fit() {
        var cw = card.clientWidth, ch = card.clientHeight;
        if (!cw || !ch) return;
        slides.forEach(function (s) {
            var im = s.querySelector('img');
            if (!im || !im.naturalWidth) return;
            s.classList.toggle('hx-wide', (im.naturalWidth / im.naturalHeight) > (cw / ch) * 1.3);
        });
    }
    slides.forEach(function (s) {
        var im = s.querySelector('img');
        if (!im) return;
        s.style.setProperty('--hx-src', 'url("' + (im.currentSrc || im.src) + '")');
        if (!im.complete) im.addEventListener('load', fit);
    });
    fit();
    window.addEventListener('resize', fit);

    // Isyarat gulir ke Mengenal Kami
    if (document.getElementById('apa-itu')) {
        var cue = document.createElement('a');
        cue.className = 'hx-cue'; cue.href = '#apa-itu';
        cue.setAttribute('aria-label', 'Gulir ke bagian Mengenal Kami');
        cue.innerHTML = '<span>Gulir</span><i></i>';
        sec.appendChild(cue);
    }

    // Mulai animasi masuk
    function go() {
        sec.classList.add('hx-in');
        setTimeout(function () { sec.classList.add('hx-done'); }, 2800);
    }
    if (reduce) { go(); return; }
    requestAnimationFrame(function () { requestAnimationFrame(go); });

    // Parallax halus saat scroll dan gerak mouse
    var sl = card.querySelector('.ins-slides'), ticking = false;
    function onScroll() {
        if (ticking) return;
        ticking = true;
        requestAnimationFrame(function () {
            ticking = false;
            var y = window.scrollY || window.pageYOffset || 0;
            if (y > sec.offsetHeight + 100) return;
            if (sl) sl.style.setProperty('--hx-py', (y * 0.05).toFixed(1) + 'px');
            if (text) text.style.setProperty('--hx-ty', (y * -0.04).toFixed(1) + 'px');
        });
    }
    window.addEventListener('scroll', onScroll, { passive: true });
    onScroll();
    if (window.matchMedia('(hover: hover) and (pointer: fine)').matches) {
        sec.addEventListener('mousemove', function (e) {
            var r = sec.getBoundingClientRect();
            var x = (e.clientX - r.left) / r.width - 0.5, yy = (e.clientY - r.top) / r.height - 0.5;
            bg.style.setProperty('--hx-mx', (x * -18).toFixed(1) + 'px');
            bg.style.setProperty('--hx-my', (yy * -14).toFixed(1) + 'px');
        });
    }
})();
</script>
</body>
</html>
