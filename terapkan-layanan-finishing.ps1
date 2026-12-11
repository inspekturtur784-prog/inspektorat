$ErrorActionPreference = 'Stop'
$path = 'resources\views\layouts\app.blade.php'
if (-not (Test-Path $path)) { throw "File tidak ditemukan: $path (jalankan dari folder root proyek)" }
$full = (Resolve-Path $path).Path
$utf8 = New-Object System.Text.UTF8Encoding($false)
$raw  = [System.IO.File]::ReadAllText($full, $utf8)
$crlf = $raw.Contains("`r`n")
$t    = $raw.Replace("`r`n", "`n")

# ---------- 1. Hapus blok finishing Layanan versi sebelumnya ----------
foreach ($m in @('layanan-finish-v1', 'layanan-soft-v2', 'layanan-btn-v3', 'layanan-final:')) {
    while ($true) {
        $s = $t.IndexOf("<!-- $m")
        if ($s -lt 0) { break }
        $e = $t.IndexOf('</script>', $s)
        if ($e -lt 0) { throw "Blok $m tidak lengkap. Dibatalkan." }
        $e += '</script>'.Length
        if ($e -lt $t.Length -and $t[$e] -eq [char]10) { $e++ }
        if (($e - $s) -gt 15000) { throw "Blok $m terlalu besar, tidak berani menghapus. Dibatalkan." }
        $t = $t.Remove($s, $e - $s)
    }
}

# ---------- 2. Blok final (gabungan) ----------
$block = @'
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
'@
$block = $block.Replace("`r`n", "`n")

$k = $t.LastIndexOf('</body>')
if ($k -lt 0) { throw 'Tag </body> tidak ditemukan. Dibatalkan.' }
$t = $t.Insert($k, $block + "`n")

# ---------- 3. Backup lalu tulis ----------
$stamp  = Get-Date -Format 'yyyyMMdd-HHmmss'
$backup = "$full.bak-layanan-$stamp"
Copy-Item $full $backup
$out = $t
if ($crlf) { $out = $t.Replace("`n", "`r`n") }
[System.IO.File]::WriteAllText($full, $out, $utf8)

Write-Host ''
Write-Host 'SELESAI. Finishing section Layanan (gabungan) diterapkan.' -ForegroundColor Green
Write-Host 'Backup:' $backup
Write-Host 'Kembalikan jika perlu: Copy-Item "' $backup '" "' $full '" -Force'