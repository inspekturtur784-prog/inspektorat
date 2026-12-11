$ErrorActionPreference = 'Stop'
$path = 'resources\views\layouts\app.blade.php'
if (-not (Test-Path $path)) { throw "File tidak ditemukan: $path (jalankan dari folder root proyek)" }
$full = (Resolve-Path $path).Path
$utf8 = New-Object System.Text.UTF8Encoding($false)
$raw  = [System.IO.File]::ReadAllText($full, $utf8)
$crlf = $raw.Contains("`r`n")
$t    = $raw.Replace("`r`n", "`n")

# ---------- 1. Hapus blok Mengenal Kami versi sebelumnya ----------
while ($true) {
    $s = $t.IndexOf('<!-- mengenal-final:')
    if ($s -lt 0) { break }
    $e = $t.IndexOf('</script>', $s)
    if ($e -lt 0) { throw 'Blok mengenal-final tidak lengkap. Dibatalkan.' }
    $e += '</script>'.Length
    if ($e -lt $t.Length -and $t[$e] -eq [char]10) { $e++ }
    if (($e - $s) -gt 25000) { throw 'Blok terlalu besar, tidak berani menghapus. Dibatalkan.' }
    $t = $t.Remove($s, $e - $s)
}

# ---------- 2. Blok redesign Mengenal Kami (v2: animasi dipoles) ----------
$block = @'
<!-- mengenal-final: redesign section Mengenal Kami (v2 animasi) -->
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
.mk-vline::after{
    content: ""; position: absolute; left: -1px; top: 0; width: 3px; height: 56px; border-radius: 3px;
    background: linear-gradient(180deg, transparent, rgba(230,201,135,.95), transparent);
    opacity: 0;
}
.mk-grid:not(.mk-2col) .mk-vline{ display: none; }

/* ===== CTA ===== */
.mk-cta{
    display: inline-flex !important; align-items: center; gap: .6em;
    margin-top: 1.7rem; padding: .78em 1.45em !important;
    border: 1px solid rgba(15,35,64,.85) !important; border-radius: 999px !important;
    background: linear-gradient(#0F2340, #0F2340) left center / 0% 100% no-repeat transparent !important;
    color: #0F2340 !important; text-decoration: none !important; font-weight: 600;
    transition: background-size .55s cubic-bezier(.2,.7,.2,1), color .4s ease, border-color .4s ease,
                transform .4s cubic-bezier(.2,.7,.2,1), box-shadow .4s ease,
                opacity .9s cubic-bezier(.2,.7,.2,1) var(--d, 0s);
}
.mk-cta.mk-cta-noafter::after{ display: none !important; }
.mk-arrow{ display: inline-block; transition: transform .4s cubic-bezier(.2,.7,.2,1), color .4s ease; }
.mk-cta:hover, .mk-cta:focus-visible{
    background-size: 100% 100% !important; border-color: #0F2340 !important;
    color: #FCFBF9 !important; transform: translateY(-2px);
    box-shadow: 0 16px 28px -18px rgba(15,35,64,.6);
}
.mk-cta:focus-visible{ outline: 2px solid rgba(201,169,110,.7); outline-offset: 3px; }
.mk-cta:hover .mk-arrow, .mk-cta:focus-visible .mk-arrow{ transform: translateX(4px); color: #E6C987; }

/* ===== Dekorasi ===== */
.mk-deco{ position: absolute; inset: 0; pointer-events: none; z-index: -1; }
.mk-ring{
    position: absolute; width: clamp(180px, 22vw, 300px); aspect-ratio: 1; border-radius: 50%;
    border: 1px solid rgba(201,169,110,.32); left: -16%; top: 50%; translate: 0 -50%;
    animation: mkFloat 12s ease-in-out infinite;
}
.mk-ring::after{
    content: ""; position: absolute; inset: 15%; border-radius: 50%; border: 1px dashed rgba(15,35,64,.08);
    animation: mkSpin 90s linear infinite;
}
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
@keyframes mkSpin{ to{ rotate: 360deg; } }
@keyframes mkShine{
    0%{ top: 0; opacity: 0; }
    15%{ opacity: 1; }
    85%{ opacity: 1; }
    100%{ top: calc(100% - 56px); opacity: 0; }
}

/* ===== Animasi masuk (hanya aktif bila JS jalan) ===== */
.mk-ready .mk-rv{
    opacity: 0; transform: translateY(16px);
    transition: opacity .9s cubic-bezier(.2,.7,.2,1) var(--d, 0s), transform 1s cubic-bezier(.2,.7,.2,1) var(--d, 0s);
}
.mk-ready .mk-cta.mk-rv{ transform: translateY(16px); }
/* Judul: fade + slide-up lembut */
.mk-ready .mk-wi{
    opacity: 0; transform: translateY(60%); filter: blur(3px);
    transition: transform 1.1s cubic-bezier(.2,.75,.15,1) var(--d, 0s),
                opacity .9s ease var(--d, 0s), filter .9s ease var(--d, 0s);
}
/* Lead: kata demi kata */
.mk-ready .mk-lead{ transform: translateY(10px); transition: transform 1.3s cubic-bezier(.2,.7,.2,1) var(--d, 0s); }
.mk-ready .mk-lw{ opacity: 0; transition: opacity .7s ease var(--d, 0s); }
/* Garis */
.mk-ready .mk-accent::after{ transform: scaleX(0); transform-origin: left; transition: transform 1s cubic-bezier(.2,.7,.2,1) var(--ad, .9s); }
.mk-ready .mk-eyebrow::before{ transform: scaleX(0); transform-origin: left; transition: transform .9s cubic-bezier(.2,.7,.2,1) .05s; }
.mk-ready .mk-vline{ transform: scaleY(0); transition: transform 1.5s cubic-bezier(.2,.7,.2,1) .35s; }
/* Dekorasi */
.mk-ready .mk-ring{ opacity: 0; scale: .9; transition: opacity 1.6s ease .15s, scale 2.2s cubic-bezier(.2,.7,.2,1) .15s; }
.mk-ready .mk-gem{ opacity: 0; transition: opacity 1.2s ease 1.2s; }
.mk-ready .mk-dots{ opacity: 0; transition: opacity 1.4s ease 1.5s; }

.mk-in .mk-rv{ opacity: 1; transform: none; }
.mk-in .mk-cta.mk-rv:not(:hover):not(:focus-visible){ transform: none; }
.mk-in .mk-wi{ opacity: 1; transform: none; filter: none; }
.mk-in .mk-lead{ transform: none; }
.mk-in .mk-lw{ opacity: 1; }
.mk-in .mk-accent::after{ transform: scaleX(1); }
.mk-in .mk-eyebrow::before{ transform: scaleX(1); }
.mk-in .mk-vline{ transform: scaleY(1); }
.mk-in .mk-vline::after{ animation: mkShine 2.6s ease-in-out 1.6s 1 both; }
.mk-in .mk-ring{ opacity: 1; scale: 1; }
.mk-in .mk-gem, .mk-in .mk-dots{ opacity: 1; }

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
    .mk-ready .mk-rv, .mk-ready .mk-wi, .mk-ready .mk-lw, .mk-ready .mk-lead, .mk-ready .mk-vline,
    .mk-ready .mk-ring, .mk-ready .mk-gem, .mk-ready .mk-dots,
    .mk-ready .mk-accent::after, .mk-ready .mk-eyebrow::before{
        opacity: 1 !important; transform: none !important; filter: none !important; scale: 1 !important;
    }
    .mk-vline::after{ display: none; }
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
    var d = 0.25, step = 0.08;
    words.forEach(function (wi, idx) { wi.style.setProperty('--d', (d + idx * step).toFixed(2) + 's'); });
    if (words.length > 1) {
        var lastW = words[words.length - 1].parentElement;
        lastW.classList.add('mk-accent');
        lastW.style.setProperty('--ad', (d + words.length * step + 0.3).toFixed(2) + 's');
    }
    var titleEnd = d + words.length * step;

    // Paragraf pertama: kalimat pertama jadi lead
    var p1 = ps[0], tn = p1.firstChild;
    while (tn && tn.nodeType === 3 && !tn.nodeValue.trim()) tn = tn.nextSibling;
    var lead = null, rest = null;
    if (tn && tn.nodeType === 3) {
        var m = tn.nodeValue.match(/^(\s*[\s\S]*?[.!?])(\s+)/);
        if (m && m[1].trim().length > 30 && (tn.nodeValue.length - m[0].length) > 20) {
            lead = document.createElement('span');
            lead.className = 'mk-lead';
            tn.nodeValue = tn.nodeValue.slice(m[0].length);
            p1.insertBefore(lead, tn);
            rest = document.createElement('span');
            rest.className = 'mk-rest';
            while (lead.nextSibling) rest.appendChild(lead.nextSibling);
            p1.appendChild(rest);
            // Lead dipecah per kata (fade bertahap)
            m[1].trim().split(/(\s+)/).forEach(function (part) {
                if (!part) return;
                if (/^\s+$/.test(part)) { lead.appendChild(document.createTextNode(part)); return; }
                var s = document.createElement('span'); s.className = 'mk-lw'; s.textContent = part;
                lead.appendChild(s);
            });
        }
    }

    // Urutan animasi paragraf
    var t = titleEnd * 0.7 + 0.1;
    eb.classList.add('mk-rv'); eb.style.setProperty('--d', '0s');
    if (lead) {
        lead.style.setProperty('--d', t.toFixed(2) + 's');
        var lws = lead.querySelectorAll('.mk-lw');
        lws.forEach(function (s, i) { s.style.setProperty('--d', (t + i * 0.022).toFixed(3) + 's'); });
        t += lws.length * 0.022 + 0.05;
        rest.classList.add('mk-rv'); rest.style.setProperty('--d', t.toFixed(2) + 's');
        t += 0.18;
    } else {
        p1.classList.add('mk-rv'); p1.style.setProperty('--d', t.toFixed(2) + 's');
        t += 0.18;
    }
    ps.slice(1).forEach(function (p) {
        p.classList.add('mk-rv'); p.style.setProperty('--d', t.toFixed(2) + 's'); t += 0.16;
    });

    // CTA ke halaman Profil
    var cta = sec.querySelector('a[href*="profil"]');
    if (cta) {
        cta.classList.add('mk-cta', 'mk-rv');
        cta.style.setProperty('--d', (t + 0.05).toFixed(2) + 's');
        var ac = getComputedStyle(cta, '::after').content;
        if (!ac || ac === 'none' || ac === '""' || ac === "''") cta.classList.add('mk-cta-noafter');
        var last = cta.lastChild;
        if (last && last.nodeType === 3 && /\u2192\s*$/.test(last.nodeValue)) {
            last.nodeValue = last.nodeValue.replace(/\s*\u2192\s*$/, ' ');
            var ar = document.createElement('span'); ar.className = 'mk-arrow'; ar.textContent = '\u2192';
            cta.appendChild(ar);
        }
    }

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

    // Picu animasi saat section terlihat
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
'@
$block = $block.Replace("`r`n", "`n")

$k = $t.LastIndexOf('</body>')
if ($k -lt 0) { throw 'Tag </body> tidak ditemukan. Dibatalkan.' }
$t = $t.Insert($k, $block + "`n")

# ---------- 3. Backup lalu tulis ----------
$stamp  = Get-Date -Format 'yyyyMMdd-HHmmss'
$backup = "$full.bak-mengenal-$stamp"
Copy-Item $full $backup
$out = $t
if ($crlf) { $out = $t.Replace("`n", "`r`n") }
[System.IO.File]::WriteAllText($full, $out, $utf8)

Write-Host ''
Write-Host 'SELESAI. Animasi section Mengenal Kami disempurnakan.' -ForegroundColor Green
Write-Host 'Backup:' $backup
Write-Host 'Kembalikan jika perlu: Copy-Item "' $backup '" "' $full '" -Force'