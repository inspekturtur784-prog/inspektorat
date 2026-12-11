$ErrorActionPreference = 'Stop'
$path = 'resources\views\partials\produk.blade.php'
if (-not (Test-Path $path)) { throw "File tidak ditemukan: $path (jalankan dari folder root proyek)" }
$full = (Resolve-Path $path).Path
$utf8 = New-Object System.Text.UTF8Encoding($false)
$raw  = [System.IO.File]::ReadAllText($full, $utf8)
$crlf = $raw.Contains("`r`n")

if ($raw.Contains('lyn-grid')) { throw 'Desain layanan baru sudah pernah diterapkan. Dibatalkan.' }
if (-not $raw.Contains('produk-grid') -or -not $raw.Contains('id="layanan"')) { throw 'Isi file tidak sesuai dugaan. Dibatalkan tanpa perubahan.' }

$new = @'
<section id="layanan" class="produk lyn-sec">
  <div class="container">
    <span class="eyebrow">PRODUK &amp; LAYANAN</span>
    <h2>Layanan yang kami sediakan</h2>
    <p class="sub">Akses layanan pengawasan Inspektorat Kota Mojokerto dengan mudah.</p>

    @php
      $layanan = [
        ['judul' => 'Konsultasi Online', 'desk' => 'Layanan konsultasi pengawasan bersama auditor kami.', 'icon' => 'bi-chat-dots', 'url' => route('konsultasi.index'), 'ext' => false],
        ['judul' => 'KMS', 'desk' => 'Sistem Manajemen Pengetahuan: pedoman & knowledge base.', 'icon' => 'bi-journal-bookmark', 'url' => route('kms.index'), 'ext' => false],
        ['judul' => 'Live Chat', 'desk' => 'Tanya langsung ke admin Inspektorat, balasan juga dikirim ke email Anda.', 'icon' => 'bi-chat-left-dots', 'url' => url('/live-chat'), 'ext' => false],
        ['judul' => 'Buletin Pengawasan', 'desk' => 'Publikasi & wawasan berkala seputar pengawasan.', 'icon' => 'bi-newspaper', 'url' => route('buletin.index'), 'ext' => false],
        ['judul' => 'e-Gratifikasi', 'desk' => 'Pelaporan gratifikasi melalui Gratifikasi Online milik KPK.', 'icon' => 'bi-gift', 'url' => 'https://gol.kpk.go.id/', 'ext' => true],
        ['judul' => 'WBS (Whistleblowing System)', 'desk' => 'Pelaporan dugaan pelanggaran internal melalui kanal resmi.', 'icon' => 'bi-shield-exclamation', 'url' => 'https://wbs.mojokertokota.go.id/', 'ext' => true],
      ];
    @endphp

    <div class="lyn-grid">
      @foreach ($layanan as $p)
        <a href="{{ $p['url'] }}" class="lyn-card" style="--i: {{ $loop->index }}"@if ($p['ext']) target="_blank" rel="noopener noreferrer"@endif>
          @if ($p['ext'])<span class="lyn-ext">Eksternal</span>@endif
          <div class="lyn-icon"><i class="bi {{ $p['icon'] }}"></i></div>
          <h3>{{ $p['judul'] }}</h3>
          <p>{{ $p['desk'] }}</p>
          <span class="lyn-go">
            <span class="lyn-go-text">Buka layanan</span>
            <span class="lyn-go-btn"><i class="bi {{ $p['ext'] ? 'bi-box-arrow-up-right' : 'bi-arrow-right' }}"></i></span>
          </span>
        </a>
      @endforeach
    </div>
  </div>
</section>

<style>
/* ===== Layanan - desain baru (semua gaya memakai awalan lyn-) ===== */
section.produk.lyn-sec{
  position: relative; overflow: hidden; padding: 88px 0 96px;
  background: linear-gradient(180deg, #f6f2e8 0%, #fbfaf6 55%, #f4f0e6 100%);
}
section.produk.lyn-sec::before{
  content: ""; position: absolute; top: -220px; right: -160px; width: 520px; height: 520px;
  border-radius: 50%; border: 1px solid rgba(197,160,89,.22);
  box-shadow: 0 0 0 60px rgba(197,160,89,.05); pointer-events: none;
}
section.produk.lyn-sec .container{ position: relative; z-index: 1; }

.lyn-grid{ display: grid; grid-template-columns: 1fr; gap: 20px; margin-top: 40px; }
@media (min-width: 640px){ .lyn-grid{ grid-template-columns: repeat(2, 1fr); } }
@media (min-width: 992px){ .lyn-grid{ grid-template-columns: repeat(3, 1fr); gap: 24px; } }

.lyn-card{
  position: relative; display: flex; flex-direction: column; gap: 14px; overflow: hidden;
  padding: 28px 26px 22px; background: #fff; color: inherit; text-decoration: none;
  border: 1px solid rgba(197,160,89,.42); border-radius: 16px;
  box-shadow: 0 10px 26px -20px rgba(11,37,69,.35);
  transition: transform .35s ease, border-color .35s ease, box-shadow .35s ease;
}
.lyn-card::before{
  content: ""; position: absolute; left: 0; right: 0; top: 0; height: 3px;
  background: linear-gradient(90deg, transparent, rgba(205,170,95,.85), transparent);
  opacity: 0; transition: opacity .35s ease;
}
.lyn-card:hover, .lyn-card:focus-visible{
  transform: translateY(-6px); border-color: rgba(197,160,89,.85);
  box-shadow: 0 24px 44px -24px rgba(11,37,69,.45);
}
.lyn-card:hover::before, .lyn-card:focus-visible::before{ opacity: 1; }
.lyn-card:focus-visible{ outline: 2px solid rgba(197,160,89,.9); outline-offset: 3px; }

.lyn-icon{
  width: 54px; height: 54px; border-radius: 14px; display: grid; place-items: center;
  background: linear-gradient(145deg, #12315f, #0a1f3f); color: #e3c785; font-size: 24px;
  box-shadow: 0 10px 18px -10px rgba(11,37,69,.7), inset 0 0 0 1px rgba(227,199,133,.25);
  transition: transform .35s ease;
}
.lyn-card:hover .lyn-icon{ transform: scale(1.06) rotate(-3deg); }

.lyn-card h3{
  margin: 0; font-family: 'Fraunces', Georgia, serif; font-size: 20px; line-height: 1.3;
  font-weight: 600; color: #0b2545;
}
.lyn-card p{ margin: 0; flex: 1; font-size: 15px; line-height: 1.65; color: #566478; }

.lyn-go{
  display: flex; align-items: center; justify-content: space-between;
  margin-top: 6px; padding-top: 16px; border-top: 1px solid rgba(11,37,69,.08);
  font-size: 14px; font-weight: 700; color: #0b2545;
}
.lyn-go-btn{
  width: 34px; height: 34px; border-radius: 50%; display: grid; place-items: center;
  border: 1px solid rgba(197,160,89,.6); color: #9b7a2f; font-size: 15px;
  transition: background .3s ease, color .3s ease, border-color .3s ease, transform .3s ease;
}
.lyn-card:hover .lyn-go-btn{ background: #0b2545; border-color: #0b2545; color: #e3c785; transform: translateX(3px); }

.lyn-ext{
  position: absolute; top: 22px; right: 22px; padding: 3px 10px; border-radius: 999px;
  font-size: 11px; font-weight: 700; letter-spacing: .06em; text-transform: uppercase;
  color: #8a6d2b; background: rgba(197,160,89,.12); border: 1px solid rgba(197,160,89,.35);
}

/* Animasi masuk saat scroll */
.lyn-sec.lyn-js:not(.is-in) .lyn-card{ opacity: 0; }
@keyframes lynUp{ from{ opacity: 0; transform: translateY(24px); } to{ opacity: 1; transform: none; } }
.lyn-sec.is-in .lyn-card{ animation: lynUp .7s cubic-bezier(.2,.7,.2,1) backwards; animation-delay: calc(var(--i) * 90ms); }

@media (max-width: 640px){
  section.produk.lyn-sec{ padding: 60px 0 68px; }
  .lyn-card{ padding: 24px 22px 20px; }
}
@media (prefers-reduced-motion: reduce){
  .lyn-card, .lyn-card *{ transition: none !important; animation: none !important; }
  .lyn-card:hover{ transform: none; }
}
</style>

<script>
(function () {
  var s = document.getElementById('layanan');
  if (!s) return;
  var reduce = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  if (reduce || !('IntersectionObserver' in window)) { s.classList.add('is-in'); return; }
  s.classList.add('lyn-js');
  var io = new IntersectionObserver(function (entries) {
    entries.forEach(function (e) {
      if (e.isIntersecting) { s.classList.add('is-in'); io.disconnect(); }
    });
  }, { threshold: 0.15 });
  io.observe(s);
})();
</script>
'@

$out = $new.Replace("`r`n", "`n")
if ($crlf) { $out = $out.Replace("`n", "`r`n") }

$stamp  = Get-Date -Format 'yyyyMMdd-HHmmss'
$backup = "$full.bak-layanan-$stamp"
Copy-Item $full $backup
[System.IO.File]::WriteAllText($full, $out, $utf8)

Write-Host ''
Write-Host 'SELESAI. Section layanan diperbarui (6 kartu).' -ForegroundColor Green
Write-Host 'Backup:' $backup
Write-Host 'Kembalikan jika perlu: Copy-Item "' $backup '" "' $full '" -Force'