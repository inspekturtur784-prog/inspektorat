$ErrorActionPreference = 'Stop'
$path = 'resources\views\layouts\app.blade.php'
if (-not (Test-Path $path)) { throw "File tidak ditemukan: $path (jalankan dari folder root proyek)" }
$full = (Resolve-Path $path).Path
$utf8 = New-Object System.Text.UTF8Encoding($false)
$raw  = [System.IO.File]::ReadAllText($full, $utf8)
$crlf = $raw.Contains("`r`n")
$t    = $raw.Replace("`r`n", "`n")

# ---------- 1. Hapus blok Hero versi sebelumnya (bisa dijalankan ulang) ----------
foreach ($m in @('<!-- hero-final-head:', '<!-- hero-final-body:')) {
    while ($true) {
        $s = $t.IndexOf($m)
        if ($s -lt 0) { break }
        $e = $t.IndexOf('</script>', $s)
        if ($e -lt 0) { throw "Blok $m tidak lengkap. Dibatalkan." }
        $e += '</script>'.Length
        if ($e -lt $t.Length -and $t[$e] -eq [char]10) { $e++ }
        if (($e - $s) -gt 40000) { throw "Blok $m terlalu besar, tidak berani menghapus. Dibatalkan." }
        $t = $t.Remove($s, $e - $s)
    }
}

# ---------- 2. Blok HEAD: CSS hero + penanda JS (dipasang sebelum </head>) ----------
$head = @'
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
'@

# ---------- 3. Blok BODY: script hero (dipasang sebelum </body>) ----------
$body = @'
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
'@

$head = $head.Replace("`r`n", "`n")
$body = $body.Replace("`r`n", "`n")

$h = $t.IndexOf('</head>')
if ($h -lt 0) { throw 'Tag </head> tidak ditemukan. Dibatalkan.' }
$t = $t.Insert($h, $head + "`n")

$k = $t.LastIndexOf('</body>')
if ($k -lt 0) { throw 'Tag </body> tidak ditemukan. Dibatalkan.' }
$t = $t.Insert($k, $body + "`n")

# ---------- 4. Backup lalu tulis ----------
$stamp  = Get-Date -Format 'yyyyMMdd-HHmmss'
$backup = "$full.bak-hero-$stamp"
Copy-Item $full $backup
$out = $t
if ($crlf) { $out = $t.Replace("`n", "`r`n") }
[System.IO.File]::WriteAllText($full, $out, $utf8)

Write-Host ''
Write-Host 'SELESAI. Hero Section diredesign.' -ForegroundColor Green
Write-Host 'Backup:' $backup
Write-Host 'Kembalikan jika perlu: Copy-Item "' $backup '" "' $full '" -Force'