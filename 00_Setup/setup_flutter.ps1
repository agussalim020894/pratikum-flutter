# =====================================================================
#  Setup Flutter untuk Praktikum Pemrograman Multiplatform (P01 - P07)
#  Dijalankan lewat file SETUP_FLUTTER.bat (klik dua kali).
#
#  Yang dilakukan skrip ini:
#   1. Mencari Flutter SDK (C:\flutter, C:\FlutterEnv\flutter, dll).
#      Jika belum ada, mengunduh Flutter stable terbaru (+/- 1 GB) dari
#      situs resmi (storage.googleapis.com) ke C:\FlutterEnv\flutter.
#   2. Menambahkan folder flutter\bin ke PATH user (jika belum ada).
#   3. Menampilkan flutter --version dan flutter doctor.
#   4. Memasang extension VS Code: Dart, Flutter, Flutter Widget Snippets,
#      Awesome Flutter Snippets, [FF] Flutter Files, Code Runner.
#   5. Menjalankan "flutter pub get" untuk project P06 dan P07.
#   6. Membuat ex1_pertama.exe (Praktikum 1) dengan "dart compile exe".
#   7. Membuka folder praktikum di VS Code.
# =====================================================================
$ErrorActionPreference = 'Continue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$Root = Split-Path -Parent $PSScriptRoot

function Step($text) {
    Write-Host ""
    Write-Host "=== $text ===" -ForegroundColor Cyan
}

# ---------------------------------------------------------------------
Step "1. Mencari Flutter SDK"
$sdk = $null
$cmd = Get-Command flutter -ErrorAction SilentlyContinue
if ($cmd) {
    $sdk = Split-Path -Parent (Split-Path -Parent $cmd.Source)
}
if (-not $sdk) {
    $candidates = @('C:\flutter', 'C:\FlutterEnv\flutter', 'D:\FlutterEnv\flutter',
                    'C:\src\flutter', "$env:USERPROFILE\flutter", "$env:USERPROFILE\dev\flutter")
    foreach ($c in $candidates) {
        if (Test-Path (Join-Path $c 'bin\flutter.bat')) { $sdk = $c; break }
    }
}

if (-not $sdk) {
    Write-Host "Flutter SDK belum ditemukan. Mengunduh Flutter stable terbaru..." -ForegroundColor Yellow
    $dest = 'C:\FlutterEnv'
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    $rel = Invoke-RestMethod 'https://storage.googleapis.com/flutter_infra_release/releases/releases_windows.json'
    $hash = $rel.current_release.stable
    $r = $rel.releases | Where-Object { $_.hash -eq $hash } | Select-Object -First 1
    $url = "$($rel.base_url)/$($r.archive)"
    $zip = Join-Path $dest 'flutter_sdk.zip'
    Write-Host "Versi : Flutter $($r.version)"
    Write-Host "Sumber: $url"
    curl.exe -L --fail -o $zip $url
    if ($LASTEXITCODE -ne 0) { Write-Host "Unduhan gagal. Periksa koneksi internet lalu jalankan ulang." -ForegroundColor Red; exit 1 }
    Write-Host "Mengekstrak ke $dest ..."
    tar.exe -xf $zip -C $dest
    Remove-Item $zip -Force
    $sdk = Join-Path $dest 'flutter'
}
Write-Host "Flutter SDK: $sdk" -ForegroundColor Green
$bin = Join-Path $sdk 'bin'
$flutter = Join-Path $bin 'flutter.bat'
$dart = Join-Path $bin 'dart.bat'

# ---------------------------------------------------------------------
Step "2. Memeriksa PATH"
$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if (-not $userPath) { $userPath = '' }
$parts = @($userPath -split ';' | Where-Object { $_ -ne '' })
if ($parts -contains $bin) {
    Write-Host "$bin sudah ada di PATH user."
} else {
    $newPath = ((@($parts) + $bin) -join ';')
    [Environment]::SetEnvironmentVariable('Path', $newPath, 'User')
    Write-Host "$bin ditambahkan ke PATH user." -ForegroundColor Green
    Write-Host "(Tutup lalu buka kembali VS Code / terminal agar PATH baru terbaca.)"
}
$env:Path = "$bin;$env:Path"

# ---------------------------------------------------------------------
Step "3. Versi Flutter & flutter doctor"
& $flutter --version
& $flutter doctor

# ---------------------------------------------------------------------
Step "4. Memasang extension VS Code"
$code = Get-Command code -ErrorAction SilentlyContinue
if (-not $code) {
    $guess = @("$env:LOCALAPPDATA\Programs\Microsoft VS Code\bin\code.cmd",
               "$env:ProgramFiles\Microsoft VS Code\bin\code.cmd",
               'D:\FlutterEnv\Microsoft VS Code\bin\code.cmd')
    foreach ($g in $guess) { if (Test-Path $g) { $code = Get-Item $g; break } }
}
if ($code) {
    $codeExe = if ($code.Source) { $code.Source } else { $code.FullName }
    $exts = @('Dart-Code.dart-code', 'Dart-Code.flutter', 'alexisvt.flutter-snippets',
              'Nash.awesome-flutter-snippets', 'gornivv.vscode-flutter-files', 'formulahendry.code-runner')
    foreach ($e in $exts) {
        Write-Host "- $e"
        & $codeExe --install-extension $e --force | Out-Null
    }
    Write-Host "Extension VS Code terpasang." -ForegroundColor Green
} else {
    Write-Host "Perintah 'code' (VS Code) tidak ditemukan. Pasang extension Dart & Flutter secara manual." -ForegroundColor Yellow
}

# ---------------------------------------------------------------------
Step "5. flutter pub get untuk project P06 dan P07"
foreach ($p in @('P06_DasarFlutter\flutter_test_app', 'P07_Widget\widget_dasar')) {
    $dir = Join-Path $Root $p
    if (Test-Path $dir) {
        Write-Host "- $p"
        Push-Location $dir
        & $flutter pub get
        Pop-Location
    }
}

# ---------------------------------------------------------------------
Step "6. Membuat ex1_pertama.exe (Praktikum 1)"
$src = Join-Path $Root 'P01_PengenalanDart\ex1_pertama.dart'
$exe = Join-Path $Root 'P01_PengenalanDart\ex1_pertama.exe'
& $dart compile exe $src -o $exe
if (Test-Path $exe) {
    Write-Host "Menjalankan ex1_pertama.exe:" -ForegroundColor Green
    & $exe
}

# ---------------------------------------------------------------------
Step "7. Membuka folder praktikum di VS Code"
if ($code) { & $codeExe $Root }

Write-Host ""
Write-Host "SELESAI. Baca README.md untuk cara menjalankan setiap praktikum." -ForegroundColor Green
