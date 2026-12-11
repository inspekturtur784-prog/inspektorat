$ErrorActionPreference = 'Stop'
$path = 'resources\views\partials\berita-slider.blade.php'
if (-not (Test-Path $path)) { throw "File tidak ditemukan: $path (jalankan dari folder root proyek)" }
$full = (Resolve-Path $path).Path
$utf8 = New-Object System.Text.UTF8Encoding($false)
$raw  = [System.IO.File]::ReadAllText($full, $utf8)
$crlf = $raw.Contains("`r`n")
$t    = $raw.Replace("`r`n", "`n")

if ($t.Contains('ins-bs-foot')) { throw 'Desain tahap 2 sepertinya sudah pernah diterapkan. Dibatalkan.' }

function Swap([string]$text, [string]$old, [string]$new, [string]$label) {
  $i = $text.IndexOf($old)
  if ($i -lt 0) { throw "Bagian tidak ditemukan: $label" }
  if ($text.IndexOf($old, $i + $old.Length) -ge 0) { throw "Bagian muncul lebih dari satu kali: $label" }
  return $text.Substring(0, $i) + $new + $text.Substring($i + $old.Length)
}

# ---------- CSS baru ----------
$newCss = @'
<style>
#artikel.ins-berita { display: none; }

/* ===== Berita Terkini - desain tahap 2 (semua gaya dibatasi di .ins-bs2) ===== */
.ins-bs2{
    --bs-gold: var(--ins-gold, #d4a94a);
    --bs-gold-soft: #e6c36f;
    --bs-radius: 16px;
    position: relative; overflow: hidden; isolation: isolate;
    padding: 88px 24px 80px;
    background:
        radial-gradient(900px 480px at 88% -8%, rgba(212,169,74,.10), transparent 60%),
        radial-gradient(800px 520px at -6% 108%, rgba(56,110,190,.18), transparent 62%),
        linear-gradient(165deg, #0d2a52 0%, #0a1f3f 48%, #07152c 100%);
}
.ins-bs2::before{
    content: ""; position: absolute; z-index: -1; top: -240px; right: -180px;
    width: 620px; height: 620px; border-radius: 50%;
    border: 1px solid rgba(212,169,74,.14);
    box-shadow: 0 0 0 70px rgba(212,169,74,.035), 0 0 0 140px rgba(212,169,74,.02);
    pointer-events: none;
}
.ins-bs2::after{
    content: ""; position: absolute; z-index: -1; inset: 0; pointer-events: none;
    background-image:
        linear-gradient(rgba(255,255,255,.025) 1px, transparent 1px),
        linear-gradient(90deg, rgba(255,255,255,.025) 1px, transparent 1px);
    background-size: 64px 64px;
    -webkit-mask-image: radial-gradient(ellipse at 20% 30%, #000 0%, transparent 70%);
    mask-image: radial-gradient(ellipse at 20% 30%, #000 0%, transparent 70%);
}
.ins-bs2 .ins-berita-inner{ position: relative; z-index: 1; }

/* Judul section + tombol navigasi */
.ins-bs2 .ins-berita-head{ gap: 22px; margin-bottom: 36px; }
.ins-bs2 .ins-berita-head h2{ font-size: clamp(24px, 3.2vw, 32px); }
.ins-bs2 .ins-berita-rule{ height: 2px; background: linear-gradient(90deg, var(--bs-gold), rgba(212,169,74,.15)); }
.ins-bs-nav{ display: flex; gap: 10px; }
.ins-bs-btn{
    width: 44px; height: 44px; border-radius: 50%; padding: 0 0 3px;
    border: 1px solid rgba(212,169,74,.7); background: rgba(255,255,255,.04);
    color: #fff; font-size: 22px; line-height: 1; cursor: pointer;
    display: grid; place-items: center;
    transition: background .25s ease, color .25s ease, border-color .25s ease, transform .25s ease, box-shadow .25s ease;
}
.ins-bs-btn:hover{ background: var(--bs-gold); color: #0b2545; border-color: var(--bs-gold); transform: translateY(-1px); box-shadow: 0 8px 18px -8px rgba(212,169,74,.6); }
.ins-bs-btn:active{ transform: scale(.94); }
.ins-bs-btn:focus-visible{ outline: 2px solid var(--bs-gold); outline-offset: 3px; }

/* Grid + transisi perpindahan berita */
.ins-bs2 .ins-berita-grid{ align-items: stretch; gap: 28px; transition: opacity .25s ease; }
.ins-bs2.is-in .ins-berita-grid.is-fading{ opacity: .35; }

/* Berita utama */
.ins-bs2 .ins-berita-featured{
    display: flex; flex-direction: column; background: #fff;
    border: 1px solid rgba(212,169,74,.55); border-radius: var(--bs-radius);
    box-shadow: 0 18px 40px -26px rgba(0,0,0,.65);
    transition: transform .35s ease, box-shadow .35s ease, border-color .35s ease;
}
.ins-bs2 .ins-berita-featured:hover{
    transform: translateY(-3px); border-color: var(--bs-gold);
    box-shadow: 0 28px 54px -26px rgba(0,0,0,.7), 0 0 0 1px rgba(212,169,74,.25);
}
.ins-bs2 .ins-berita-featured-img{ position: relative; flex: 1 1 auto; min-height: 270px; aspect-ratio: auto; overflow: hidden; }
.ins-bs2 .ins-berita-featured-img img{
    position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; display: block;
    transition: transform .9s cubic-bezier(.2,.7,.2,1);
}
.ins-bs2 .ins-berita-featured:hover .ins-berita-featured-img img{ transform: scale(1.045); }
.ins-bs2 .ins-berita-featured-img::after{
    content: ""; position: absolute; inset: 0; pointer-events: none;
    background: linear-gradient(180deg, rgba(6,20,40,.30) 0%, transparent 35%, transparent 62%, rgba(6,20,40,.32) 100%);
}
.ins-bs2 .ins-bs2-cat{
    position: absolute; z-index: 2; top: 16px; left: 16px;
    padding: 7px 16px; border-radius: 999px;
    background: linear-gradient(135deg, #e6c36f, #c9a227); color: #0b2545;
    border: 1px solid rgba(255,255,255,.35);
    font-size: 12px; font-weight: 800; letter-spacing: .08em; text-transform: uppercase;
    box-shadow: 0 6px 16px -6px rgba(0,0,0,.5);
}
.ins-bs2 .ins-bs2-cat:empty{ display: none; }
.ins-bs2 .ins-berita-featured-body{ flex: 0 0 auto; display: flex; flex-direction: column; padding: 22px 26px 22px; }
.ins-bs2 .ins-berita-featured-body .ins-berita-date{
    display: flex; align-items: center; gap: 10px; margin: 0 0 10px;
    font-size: 12.5px; font-weight: 600; letter-spacing: .06em; text-transform: uppercase; color: #6b7a8c;
}
.ins-bs2 .ins-berita-featured-body .ins-berita-date::before{ content: ""; width: 22px; height: 2px; border-radius: 2px; background: var(--bs-gold); }
.ins-bs2 .ins-berita-featured-body h3{
    font-size: clamp(19px, 1.9vw, 23px); line-height: 1.3; font-weight: 700; color: #0b2545; margin: 0 0 12px;
    display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; overflow: hidden;
}
.ins-bs2 .ins-bs2-excerpt{
    margin: 0 0 16px; color: #52627a; font-size: 14.5px; line-height: 1.65;
    display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; overflow: hidden;
}
.ins-bs2 .ins-bs2-excerpt:empty{ display: none; }
.ins-bs2 .ins-berita-featured-body .ins-berita-read{
    display: flex; align-items: center; justify-content: space-between;
    margin-top: auto; padding-top: 14px; border-top: 1px solid rgba(11,37,69,.1);
    color: #0b2545; font-size: 13.5px; font-weight: 700;
}
.ins-bs2 .ins-berita-featured-body .ins-berita-read::after{ content: "\2192"; color: #b8892a; font-size: 18px; transition: transform .3s ease; }
.ins-bs2 .ins-berita-featured:hover .ins-berita-read::after{ transform: translateX(5px); }

/* Kartu berita di kanan */
.ins-bs2 .ins-bs2-side{ display: flex; flex-direction: column; }
.ins-bs2 .ins-berita-list{ flex: 1; gap: 12px; }
.ins-bs2 .ins-berita-item{
    position: relative; flex: 1; align-items: center; gap: 16px; padding: 12px 16px 12px 12px;
    border: 1px solid rgba(212,169,74,.38); border-radius: var(--bs-radius);
    background: linear-gradient(135deg, rgba(255,255,255,.07), rgba(255,255,255,.025));
    transition: transform .3s ease, border-color .3s ease, background .3s ease, box-shadow .3s ease;
}
.ins-bs2 .ins-berita-item::after{
    content: "\203A"; margin-left: auto; padding-left: 4px; font-size: 26px; line-height: 1;
    color: var(--bs-gold); opacity: .55; transition: transform .3s ease, opacity .3s ease;
}
.ins-bs2 .ins-berita-item:hover{
    transform: translateX(5px); border-color: var(--bs-gold);
    background: linear-gradient(135deg, rgba(255,255,255,.12), rgba(255,255,255,.04));
    box-shadow: 0 14px 28px -16px rgba(0,0,0,.6), 0 0 24px -8px rgba(212,169,74,.28);
}
.ins-bs2 .ins-berita-item:hover::after{ transform: translateX(3px); opacity: 1; }
.ins-bs2 .ins-berita-item-thumb{
    width: 112px; height: 84px; border-radius: 12px; overflow: hidden; flex-shrink: 0;
    box-shadow: 0 6px 14px -8px rgba(0,0,0,.6);
}
.ins-bs2 .ins-berita-item-thumb img{ width: 100%; height: 100%; object-fit: cover; display: block; transition: transform .6s cubic-bezier(.2,.7,.2,1); }
.ins-bs2 .ins-berita-item:hover .ins-berita-item-thumb img{ transform: scale(1.08); }
.ins-bs2 .ins-berita-item-body{ flex: 1; min-width: 0; }
.ins-bs2 .ins-berita-item .ins-berita-date{
    display: flex; align-items: center; flex-wrap: wrap; gap: 6px 8px; margin: 0 0 6px;
    font-size: 12.5px; color: rgba(255,255,255,.7);
}
.ins-bs2 .ins-berita-item-body h4{
    font-size: 15.5px; line-height: 1.4; font-weight: 700; color: #fff; margin: 0 0 6px;
    display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden;
}
.ins-bs2 .ins-berita-item .ins-berita-read{ font-size: 13px; font-weight: 600; color: var(--bs-gold-soft); }

/* Label kategori */
.ins-bs2 .ins-bs2-tag{
    font-style: normal; display: inline-block; padding: 3px 10px; border-radius: 999px;
    background: rgba(212,169,74,.16); border: 1px solid rgba(212,169,74,.35); color: var(--bs-gold-soft);
    font-size: 11px; font-weight: 700; letter-spacing: .05em; text-transform: uppercase;
}
.ins-bs2 .ins-bs2-tag[data-c="pengumuman"]{ background: rgba(110,170,255,.14); border-color: rgba(110,170,255,.38); color: #a6cbff; }
.ins-bs2 .ins-bs2-tag[data-c="kegiatan"]{ background: rgba(70,200,160,.13); border-color: rgba(70,200,160,.36); color: #8fe0c3; }

/* Berita lainnya */
.ins-bs2 .ins-berita-more{ margin-top: 14px; text-align: right; }
.ins-bs2 .ins-berita-more a{ display: inline-flex; align-items: center; gap: 8px; font-size: 13.5px; font-weight: 600; color: #fff; text-decoration: none; }
.ins-bs2 .ins-berita-more a::after{ content: "\2192"; color: var(--bs-gold); transition: transform .3s ease; }
.ins-bs2 .ins-berita-more a:hover{ text-decoration: none; color: var(--bs-gold-soft); }
.ins-bs2 .ins-berita-more a:hover::after{ transform: translateX(4px); }

/* Indikator slide */
.ins-bs-foot{ display: flex; align-items: center; gap: 18px; margin-top: 28px; }
.ins-bs-dots{ display: flex; align-items: center; flex-wrap: wrap; gap: 8px; }
.ins-bs-dot{ width: 9px; height: 9px; border-radius: 50%; border: 0; padding: 0; cursor: pointer; background: rgba(255,255,255,.3); transition: width .3s ease, background .3s ease; }
.ins-bs-dot:hover{ background: rgba(255,255,255,.6); }
.ins-bs-dot.on{ width: 30px; border-radius: 999px; background: linear-gradient(90deg, #e6c36f, #c9a227); }
.ins-bs-count{ margin-left: auto; font-size: 13px; letter-spacing: .12em; color: rgba(255,255,255,.6); font-variant-numeric: tabular-nums; }
.ins-bs-count:empty{ display: none; }

/* Animasi masuk saat scroll */
.ins-bs2.ins-bs-js:not(.is-in) .ins-berita-head,
.ins-bs2.ins-bs-js:not(.is-in) .ins-berita-grid,
.ins-bs2.ins-bs-js:not(.is-in) .ins-bs-foot{ opacity: 0; }
@keyframes bsUp{ from{ opacity: 0; transform: translateY(26px); } to{ opacity: 1; transform: none; } }
.ins-bs2.is-in .ins-berita-head{ animation: bsUp .7s cubic-bezier(.2,.7,.2,1) backwards; }
.ins-bs2.is-in .ins-berita-grid{ animation: bsUp .8s .12s cubic-bezier(.2,.7,.2,1) backwards; }
.ins-bs2.is-in .ins-bs-foot{ animation: bsUp .8s .3s cubic-bezier(.2,.7,.2,1) backwards; }

/* Responsif */
@media (max-width: 900px){
    .ins-bs2{ padding: 64px 20px 60px; }
    .ins-bs2 .ins-berita-featured-img{ flex: none; min-height: 0; aspect-ratio: 16/10; }
}
@media (max-width: 560px){
    .ins-bs2{ padding: 52px 16px 48px; }
    .ins-bs2 .ins-berita-head{ gap: 14px; margin-bottom: 26px; }
    .ins-bs-btn{ width: 40px; height: 40px; }
    .ins-bs2 .ins-berita-featured-body{ padding: 18px 18px 18px; }
    .ins-bs2 .ins-berita-item{ gap: 12px; padding: 10px 12px 10px 10px; }
    .ins-bs2 .ins-berita-item::after{ display: none; }
    .ins-bs2 .ins-berita-item-thumb{ width: 88px; height: 68px; border-radius: 10px; }
    .ins-bs2 .ins-berita-item-body h4{ font-size: 14.5px; }
    .ins-bs-count{ display: none; }
}
@media (prefers-reduced-motion: reduce){
    .ins-bs2 *, .ins-bs2 *::before, .ins-bs2 *::after{ transition: none !important; animation: none !important; }
    .ins-bs2 .ins-berita-featured:hover .ins-berita-featured-img img,
    .ins-bs2 .ins-berita-item:hover .ins-berita-item-thumb img{ transform: none !important; }
}
</style>
'@

$m = [regex]::Matches($t, '(?s)<style>.*?</style>')
if ($m.Count -ne 1) { throw "Jumlah blok <style> tidak sesuai harapan ($($m.Count))" }
$t = Swap $t $m[0].Value $newCss 'blok CSS'

# ---------- Markup: indikator + penghitung ----------
$oldDots = @'
<div class="ins-bs-dots" data-bs-dots></div>
'@
$newDots = @'
<div class="ins-bs-foot">
      <div class="ins-bs-dots" data-bs-dots></div>
      <span class="ins-bs-count" data-bs-count></span>
    </div>
'@
$t = Swap $t $oldDots $newDots 'indikator slide'

# ---------- Markup: warna kategori pada kartu kanan ----------
$oldTag = @'
<em class="ins-bs2-tag">{{ \Illuminate\Support\Str::title(trim((string) $a->category)) }}</em>
'@
$newTag = @'
<em class="ins-bs2-tag" data-c="{{ strtolower(trim((string) $a->category)) }}">{{ \Illuminate\Support\Str::title(trim((string) $a->category)) }}</em>
'@
$t = Swap $t $oldTag $newTag 'label kategori (Blade)'

# ---------- JS: warna kategori saat slide berganti ----------
$oldJsTag = @'
if (d.cat) dt.appendChild(el('em', 'ins-bs2-tag', d.cat));
'@
$newJsTag = @'
if (d.cat) {
        var tg = el('em', 'ins-bs2-tag', d.cat);
        tg.setAttribute('data-c', String(d.cat).toLowerCase());
        dt.appendChild(tg);
      }
'@
$t = Swap $t $oldJsTag $newJsTag 'label kategori (JS)'

# ---------- JS: penghitung slide ----------
$oldDotsVar = @'
var dots = dotsBox.children;
'@
$newDotsVar = @'
var cn = sec.querySelector('[data-bs-count]');
    if (cn) {
      var pad = function (n) { return n < 10 ? '0' + n : String(n); };
      cn.textContent = pad(idx + 1) + ' / ' + pad(data.length);
    }

    var dots = dotsBox.children;
'@
$t = Swap $t $oldDotsVar $newDotsVar 'penghitung slide'

# ---------- JS: animasi masuk saat scroll ----------
$oldEnd = "</script>`n@endif"
$newEnd = @'
</script>

<script>
(function () {
  var sec = document.getElementById('berita-terkini');
  if (!sec) return;
  var reduce = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  if (reduce || !('IntersectionObserver' in window)) { sec.classList.add('is-in'); return; }
  sec.classList.add('ins-bs-js');
  var io = new IntersectionObserver(function (entries) {
    entries.forEach(function (e) {
      if (e.isIntersecting) { sec.classList.add('is-in'); io.disconnect(); }
    });
  }, { threshold: 0.12 });
  io.observe(sec);
})();
</script>
@endif
'@
$newEnd = $newEnd.TrimEnd("`r", "`n")
$t = Swap $t $oldEnd $newEnd 'akhir file'

# ---------- Tulis (backup dulu) ----------
$stamp  = Get-Date -Format 'yyyyMMdd-HHmmss'
$backup = "$full.bak-desain2-$stamp"
Copy-Item $full $backup
$out = $t
if ($crlf) { $out = $t.Replace("`n", "`r`n") }
[System.IO.File]::WriteAllText($full, $out, $utf8)

Write-Host ''
Write-Host 'SELESAI. File diperbarui:' $full -ForegroundColor Green
Write-Host 'Backup:' $backup
Write-Host 'Kembalikan jika perlu: Copy-Item "' $backup '" "' $full '" -Force'