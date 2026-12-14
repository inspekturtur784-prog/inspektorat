@php
    // GANTI nilai 'url' dengan tautan/route() yang SAMA PERSIS seperti di kode kartu lama.
    $layanan = [
        ['judul' => 'Konsultasi Online', 'desk' => 'Layanan konsultasi pengawasan bersama auditor kami.', 'url' => route('konsultasi.index'), 'eksternal' => false, 'ikon' => 'chat'],
        ['judul' => 'KMS', 'desk' => 'Sistem Manajemen Pengetahuan: pedoman & knowledge base.', 'url' => route('kms.index'), 'eksternal' => false, 'ikon' => 'book'],
        ['judul' => 'Live Chat', 'desk' => 'Tanya langsung ke admin Inspektorat, balasan juga dikirim ke email Anda.', 'url' => url('/live-chat'), 'eksternal' => false, 'ikon' => 'message'],
        ['judul' => 'Buletin Pengawasan', 'desk' => 'Publikasi & wawasan berkala seputar pengawasan.', 'url' => route('buletin.index'), 'eksternal' => false, 'ikon' => 'news'],
        ['judul' => 'e-Gratifikasi', 'desk' => 'Pelaporan gratifikasi melalui Gratifikasi Online milik KPK.', 'url' => 'https://gol.kpk.go.id/', 'eksternal' => true, 'ikon' => 'gift'],
        ['judul' => 'WBS (Whistleblowing System)', 'desk' => 'Pelaporan dugaan pelanggaran internal melalui kanal resmi.', 'url' => 'https://wbs.mojokertokota.go.id/', 'eksternal' => true, 'ikon' => 'shield'],
    ];
    $ikon = [
        'chat'    => '<path d="M21 12a8 8 0 0 1-11.6 7.1L4 20l1-4.6A8 8 0 1 1 21 12z"/><path d="M8.5 12h.01M12 12h.01M15.5 12h.01"/>',
        'book'    => '<path d="M5 4h11a3 3 0 0 1 3 3v13H8a3 3 0 0 1-3-3V4z"/><path d="M5 17a3 3 0 0 1 3-3h11M10 8h5"/>',
        'message' => '<rect x="3" y="4" width="18" height="14" rx="3"/><path d="M8 21l3-3M8.5 10h.01M12 10h.01M15.5 10h.01"/>',
        'news'    => '<rect x="4" y="4" width="16" height="16" rx="2"/><path d="M8 9h8M8 13h8M8 17h4"/>',
        'gift'    => '<rect x="3" y="8" width="18" height="4" rx="1"/><path d="M12 8v13M5 12v8a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1v-8M12 8c-1-3-5-4-5-1.5S10 8 12 8zm0 0c1-3 5-4 5-1.5S14 8 12 8z"/>',
        'shield'  => '<path d="M12 3l7 3v5c0 4.5-3 8-7 10-4-2-7-5.5-7-10V6l7-3z"/><path d="M12 8v4M12 15.5h.01"/>',
    ];
@endphp

<section class="lyn" id="layanan" aria-labelledby="lyn-title">
    <div class="lyn__container">
        <div class="lyn__head">
            <span class="lyn__eyebrow">Produk &amp; Layanan</span>
            <h2 class="lyn__title" id="lyn-title">Layanan yang kami sediakan</h2>
            <p class="lyn__sub">Akses layanan pengawasan Inspektorat Kota Mojokerto dengan mudah.</p>
        </div>

        <div class="lyn__carousel">
            <div class="lyn__track" tabindex="0" aria-label="Daftar layanan">
                @foreach ($layanan as $i => $l)
                    <a class="lyn__card" style="--i: {{ $i }}" href="{{ $l['url'] }}"
                       @if ($l['eksternal']) target="_blank" rel="noopener noreferrer" @endif>
                        @if ($l['eksternal'])
                            <span class="lyn__badge">Eksternal</span>
                        @endif
                        <span class="lyn__icon" aria-hidden="true">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">{!! $ikon[$l['ikon']] !!}</svg>
                        </span>
                        <h3 class="lyn__name">{{ $l['judul'] }}</h3>
                        <p class="lyn__desc">{{ $l['desk'] }}</p>
                        <span class="lyn__cta">
                            <span>Buka layanan</span>
                            <span class="lyn__arrow" aria-hidden="true">
                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                    @if ($l['eksternal'])
                                        <path d="M7 17L17 7M9 7h8v8"/>
                                    @else
                                        <path d="M5 12h14M13 6l6 6-6 6"/>
                                    @endif
                                </svg>
                            </span>
                        </span>
                    </a>
                @endforeach
            </div>

            <div class="lyn__controls" aria-label="Navigasi carousel layanan">
                <button type="button" class="lyn__nav" data-dir="-1" aria-label="Layanan sebelumnya">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M15 6l-6 6 6 6"/></svg>
                </button>
                <div class="lyn__dots" role="tablist" aria-label="Posisi layanan">
                    @foreach ($layanan as $i => $l)
                        <button type="button" class="lyn__dot" data-i="{{ $i }}" aria-label="Layanan {{ $i + 1 }}"></button>
                    @endforeach
                </div>
                <button type="button" class="lyn__nav" data-dir="1" aria-label="Layanan berikutnya">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 6l6 6-6 6"/></svg>
                </button>
            </div>
        </div>
    </div>
</section>

<style>
.lyn{--navy:#0f1f3d;--navy-2:#1a2f57;--gold:#b8924a;--gold-soft:#e6d5ae;--ink:#52607a;--line:#eceae4;padding:72px 0;background:#fbfaf7}
.lyn *{box-sizing:border-box}
.lyn__container{width:100%;max-width:1240px;margin:0 auto;padding:0 24px}
.lyn__head{margin-bottom:40px}
.lyn__eyebrow{display:inline-flex;align-items:center;gap:12px;font-size:12px;font-weight:700;letter-spacing:.18em;text-transform:uppercase;color:var(--gold)}
.lyn__eyebrow::before{content:"";width:28px;height:2px;background:var(--gold)}
.lyn__title{margin:12px 0 8px;font-size:clamp(26px,4vw,36px);line-height:1.2;color:var(--navy)}
.lyn__sub{margin:0;color:var(--ink);font-size:16px}

.lyn__track{display:grid;grid-template-columns:repeat(3,1fr);gap:24px}

.lyn__card{position:relative;display:flex;flex-direction:column;padding:28px;background:#fff;border:1px solid var(--line);border-radius:16px;color:inherit;text-decoration:none;overflow:hidden;
  box-shadow:0 1px 2px rgba(15,31,61,.04);
  transition:transform .35s cubic-bezier(.2,.7,.2,1),box-shadow .35s ease,border-color .35s ease}
.lyn__card::before{content:"";position:absolute;left:12%;right:12%;top:0;height:2px;background:linear-gradient(90deg,transparent,var(--gold),transparent);opacity:0;transition:opacity .35s ease}
.lyn__card:hover,.lyn__card:focus-visible{transform:translateY(-4px);border-color:var(--gold-soft);box-shadow:0 16px 36px -12px rgba(15,31,61,.18)}
.lyn__card:hover::before,.lyn__card:focus-visible::before{opacity:1}
.lyn__card:focus-visible{outline:2px solid var(--gold);outline-offset:3px}

.lyn__icon{display:grid;place-items:center;width:52px;height:52px;border-radius:14px;background:linear-gradient(145deg,var(--navy-2),var(--navy));color:#fff;margin-bottom:18px;transition:transform .35s ease}
.lyn__icon svg{width:26px;height:26px}
.lyn__card:hover .lyn__icon{transform:translateY(-2px) scale(1.06) rotate(-4deg)}

.lyn__name{margin:0 0 8px;font-size:20px;line-height:1.3;color:var(--navy)}
.lyn__desc{margin:0 0 24px;font-size:14.5px;line-height:1.6;color:var(--ink);flex:1}

.lyn__cta{display:flex;align-items:center;justify-content:space-between;padding-top:16px;border-top:1px solid var(--line);font-size:14px;font-weight:600;color:var(--navy)}
.lyn__arrow{display:grid;place-items:center;width:32px;height:32px;border-radius:50%;border:1px solid var(--gold-soft);color:var(--gold);transition:background .3s,color .3s,transform .3s,border-color .3s}
.lyn__arrow svg{width:16px;height:16px}
.lyn__card:hover .lyn__arrow{background:var(--navy);border-color:var(--navy);color:#fff;transform:translateX(3px)}

.lyn__badge{position:absolute;top:16px;right:16px;padding:4px 10px;border-radius:999px;background:#faf5ea;border:1px solid var(--gold-soft);font-size:10px;font-weight:700;letter-spacing:.08em;text-transform:uppercase;color:var(--gold)}

.lyn__controls{display:none}

/* Scroll reveal */
.lyn.is-js .lyn__card{opacity:0;transform:translateY(18px);transition:opacity .6s ease,transform .6s cubic-bezier(.2,.7,.2,1),box-shadow .35s ease,border-color .35s ease;transition-delay:calc(var(--i)*70ms)}
.lyn.is-js.is-visible .lyn__card{opacity:1;transform:none}
.lyn.is-js.is-visible .lyn__card:hover,.lyn.is-js.is-visible .lyn__card:focus-visible{transform:translateY(-4px);transition-delay:0s}

/* Tablet */
@media (max-width:1023px){
  .lyn{padding:56px 0}
  .lyn__track{grid-template-columns:repeat(2,1fr);gap:20px}
}

/* Mobile: carousel */
@media (max-width:639px){
  .lyn{padding:44px 0}
  .lyn__container{padding:0 16px}
  .lyn__track{display:flex;gap:16px;overflow-x:auto;scroll-snap-type:x mandatory;-webkit-overflow-scrolling:touch;scrollbar-width:none;padding:6px 16px 18px;margin:0 -16px;scroll-padding:0 16px}
  .lyn__track::-webkit-scrollbar{display:none}
  .lyn__card{flex:0 0 min(84%,360px);scroll-snap-align:start}
  .lyn.is-js .lyn__card{transition-delay:0s}
  .lyn__controls{display:flex;align-items:center;justify-content:center;gap:16px;margin-top:6px}
  .lyn__nav{display:grid;place-items:center;width:40px;height:40px;border-radius:50%;border:1px solid var(--gold-soft);background:#fff;color:var(--navy);cursor:pointer;transition:background .25s,color .25s}
  .lyn__nav svg{width:18px;height:18px}
  .lyn__nav:hover,.lyn__nav:focus-visible{background:var(--navy);color:#fff}
  .lyn__nav:disabled{opacity:.35;pointer-events:none}
  .lyn__dots{display:flex;gap:8px}
  .lyn__dot{width:8px;height:8px;padding:0;border:0;border-radius:999px;background:#d9d4c6;cursor:pointer;transition:width .3s,background .3s}
  .lyn__dot.is-active{width:22px;background:var(--gold)}
}

@media (prefers-reduced-motion:reduce){
  .lyn *,.lyn *::before{transition:none!important;animation:none!important}
  .lyn__track{scroll-behavior:auto}
  .lyn.is-js .lyn__card{opacity:1;transform:none}
}
</style>

<script>
(function () {
  var root = document.getElementById('layanan');
  if (!root) return;
  root.classList.add('is-js');

  // Scroll reveal
  if ('IntersectionObserver' in window) {
    var io = new IntersectionObserver(function (e) {
      if (e[0].isIntersecting) { root.classList.add('is-visible'); io.disconnect(); }
    }, { threshold: 0.12 });
    io.observe(root.querySelector('.lyn__track'));
  } else { root.classList.add('is-visible'); }

  // Carousel (aktif visual hanya di mobile lewat CSS)
  var track = root.querySelector('.lyn__track');
  var cards = [].slice.call(track.querySelectorAll('.lyn__card'));
  var dots  = [].slice.call(root.querySelectorAll('.lyn__dot'));
  var prev  = root.querySelector('[data-dir="-1"]');
  var next  = root.querySelector('[data-dir="1"]');

  function current() {
    var left = track.scrollLeft, best = 0, min = Infinity;
    cards.forEach(function (c, i) {
      var d = Math.abs(c.offsetLeft - track.offsetLeft - left - 16);
      if (d < min) { min = d; best = i; }
    });
    return best;
  }
  function goTo(i) {
    i = Math.max(0, Math.min(cards.length - 1, i));
    track.scrollTo({ left: cards[i].offsetLeft - track.offsetLeft - 16, behavior: 'smooth' });
  }
  function sync() {
    var i = current();
    dots.forEach(function (d, k) { d.classList.toggle('is-active', k === i); });
    prev.disabled = i === 0;
    next.disabled = i === cards.length - 1;
  }
  prev.addEventListener('click', function () { goTo(current() - 1); });
  next.addEventListener('click', function () { goTo(current() + 1); });
  dots.forEach(function (d) { d.addEventListener('click', function () { goTo(+d.dataset.i); }); });

  var t;
  track.addEventListener('scroll', function () { clearTimeout(t); t = setTimeout(sync, 60); }, { passive: true });
  window.addEventListener('resize', sync);
  sync();
})();
</script>