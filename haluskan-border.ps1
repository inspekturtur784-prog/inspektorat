$ErrorActionPreference = 'Stop'
$path = 'resources\views\partials\berita-slider.blade.php'
if (-not (Test-Path $path)) { throw "File tidak ditemukan: $path (jalankan dari folder root proyek)" }
$full = (Resolve-Path $path).Path
$utf8 = New-Object System.Text.UTF8Encoding($false)
$raw  = [System.IO.File]::ReadAllText($full, $utf8)
$crlf = $raw.Contains("`r`n")
$t    = $raw.Replace("`r`n", "`n")

if ($t.Contains('--bs-line:')) { throw 'Penyempurnaan border sudah pernah diterapkan. Dibatalkan.' }
if (-not $t.Contains('ins-bs-foot')) { throw 'Desain tahap 2 belum terpasang di file ini. Dibatalkan.' }

function Swap([string]$text, [string]$old, [string]$new, [string]$label) {
  $i = $text.IndexOf($old)
  if ($i -lt 0) { throw "Bagian tidak ditemukan: $label" }
  if ($text.IndexOf($old, $i + $old.Length) -ge 0) { throw "Bagian muncul lebih dari satu kali: $label" }
  return $text.Substring(0, $i) + $new + $text.Substring($i + $old.Length)
}

# Variabel warna border
$t = Swap $t '--bs-gold-soft: #e6c36f;' @'
--bs-gold-soft: #e6c36f;
    --bs-line: rgba(217,192,138,.32);
    --bs-line-hover: rgba(231,208,158,.62);
'@.TrimEnd("`r","`n") 'variabel warna'

# Kartu besar: border tipis + transparan
$t = Swap $t 'border: 1px solid rgba(212,169,74,.55); border-radius: var(--bs-radius);' `
  'border: 1px solid var(--bs-line); background-clip: padding-box; border-radius: var(--bs-radius);' 'border kartu besar'

# Kartu besar: hover
$t = Swap $t 'transform: translateY(-3px); border-color: var(--bs-gold);' `
  'transform: translateY(-3px); border-color: var(--bs-line-hover);' 'hover kartu besar'
$t = Swap $t 'box-shadow: 0 28px 54px -26px rgba(0,0,0,.7), 0 0 0 1px rgba(212,169,74,.25);' `
  'box-shadow: 0 28px 54px -26px rgba(0,0,0,.7);' 'ring hover kartu besar'

# Kartu kecil: border tipis + transparan
$t = Swap $t 'border: 1px solid rgba(212,169,74,.38); border-radius: var(--bs-radius);' `
  'border: 1px solid var(--bs-line); border-radius: var(--bs-radius);' 'border kartu kecil'
$t = Swap $t 'background: linear-gradient(135deg, rgba(255,255,255,.07), rgba(255,255,255,.025));' `
  'background: linear-gradient(135deg, rgba(255,255,255,.07), rgba(255,255,255,.025)); background-clip: padding-box;' 'background kartu kecil'

# Kartu kecil: hover
$t = Swap $t 'transform: translateX(5px); border-color: var(--bs-gold);' `
  'transform: translateX(5px); border-color: var(--bs-line-hover);' 'hover kartu kecil'

# Backup lalu tulis
$stamp  = Get-Date -Format 'yyyyMMdd-HHmmss'
$backup = "$full.bak-border-$stamp"
Copy-Item $full $backup
$out = $t
if ($crlf) { $out = $t.Replace("`n", "`r`n") }
[System.IO.File]::WriteAllText($full, $out, $utf8)

Write-Host ''
Write-Host 'SELESAI. Border diperhalus.' -ForegroundColor Green
Write-Host 'Backup:' $backup
Write-Host 'Kembalikan jika perlu: Copy-Item "' $backup '" "' $full '" -Force'