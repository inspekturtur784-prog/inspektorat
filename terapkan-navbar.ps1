$ErrorActionPreference = 'Stop'
$path = 'resources\views\layouts\app.blade.php'
if (-not (Test-Path $path)) { throw "File tidak ditemukan: $path (jalankan dari folder root proyek)" }
$full = (Resolve-Path $path).Path
$utf8 = New-Object System.Text.UTF8Encoding($false)
$raw  = [System.IO.File]::ReadAllText($full, $utf8)
$crlf = $raw.Contains("`r`n")
$t    = $raw.Replace("`r`n", "`n")

if ($t.Contains('nav-modern-v2')) { throw 'Navbar tahap B sudah pernah diterapkan. Dibatalkan.' }

# ---------- 1. Hapus dropdown Layanan ----------
$startMark = '<!-- Dropdown Layanan (SKM Sudah Dihapus dari Sini) -->'
$endMark   = '<a href="{{ url(''/berita'') }}">Berita</a>'
$i = $t.IndexOf($startMark)
if ($i -lt 0) { throw 'Blok dropdown Layanan tidak ditemukan (mungkin sudah dihapus). Dibatalkan.' }
if ($t.IndexOf($startMark, $i + 1) -ge 0) { throw 'Penanda dropdown Layanan muncul lebih dari satu kali. Dibatalkan.' }
$j = $t.IndexOf($endMark, $i)
if ($j -lt 0) { throw 'Link Berita setelah dropdown tidak ditemukan. Dibatalkan.' }

$lsI = $t.LastIndexOf("`n", $i) + 1
$lsJ = $t.LastIndexOf("`n", $j) + 1
if ($lsJ -le $lsI) { throw 'Posisi blok tidak masuk akal. Dibatalkan.' }
$removed = $t.Substring($lsI, $lsJ - $lsI)
if (-not $removed.Contains('curhatningita') -or -not $removed.Contains('wbs.mojokertokota.go.id')) { throw 'Isi blok yang akan dihapus tidak sesuai dugaan. Dibatalkan.' }
if ($removed.Contains('Dropdown Informasi') -or $removed.Length -gt 3500) { throw 'Blok yang akan dihapus terlalu besar. Dibatalkan.' }
$t = $t.Remove($lsI, $lsJ - $lsI)

# ---------- 2. Tambah CSS + JS navbar modern sebelum </body> ----------
$block = @'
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
'@
$block = $block.Replace("`r`n", "`n")

$k = $t.LastIndexOf('</body>')
if ($k -lt 0) { throw 'Tag </body> tidak ditemukan. Dibatalkan.' }
$t = $t.Insert($k, $block + "`n")

# ---------- 3. Backup lalu tulis ----------
$stamp  = Get-Date -Format 'yyyyMMdd-HHmmss'
$backup = "$full.bak-navbar-$stamp"
Copy-Item $full $backup
$out = $t
if ($crlf) { $out = $t.Replace("`n", "`r`n") }
[System.IO.File]::WriteAllText($full, $out, $utf8)

Write-Host ''
Write-Host 'SELESAI. Menu Layanan dihapus dan navbar dipercantik.' -ForegroundColor Green
Write-Host 'Backup:' $backup
Write-Host 'Kembalikan jika perlu: Copy-Item "' $backup '" "' $full '" -Force'