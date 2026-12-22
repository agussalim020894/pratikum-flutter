# Jelajah Riau

Aplikasi Android proyek Pemrograman Multiplatform, tahap P8 sampai P12, plus semua tantangan opsional P8–P11.
Dibuat dengan template **Flutter 3.50.3 (Dart 3.14)**, Material 3, tema `ColorScheme.fromSeed(seedColor: Colors.teal)` (terang dan gelap).

## 1. Upgrade Flutter dulu (wajib)

Project ini butuh Dart 3.14. Buka **Command Prompt** atau **PowerShell**, lalu jalankan:

```
flutter upgrade
flutter --version
```

Pastikan tertulis `Flutter 3.50.3` sebelum membuka project. Kalau belum, `pub get` akan gagal dengan pesan
"The current Dart SDK version is 3.13.7".

## 2. API key OpenWeather (P12)

1. Daftar gratis di openweathermap.org → menu **API keys** → salin key. Key baru butuh waktu sampai sekitar 2 jam untuk aktif.
2. Buka file `env.json` di folder ini, isi key-nya:
   ```json
   { "OWM_API_KEY": "key_kalian_di_sini" }
   ```
3. `env.json` sudah masuk `.gitignore`, jadi key tidak ikut ter-push ke GitHub. Yang ikut hanya `env.example.json` (key palsu).

Selama key masih kosong, kartu cuaca menampilkan "API key belum diatur" dan aplikasi tetap jalan.

## 3. Menjalankan di Android Studio

1. **File → Open** → pilih folder `jelajah_riau` ini. Flutter SDK diarahkan ke `C:\flutter`
   (**File → Settings → Languages & Frameworks → Flutter**).
2. Klik **Pub get** kalau diminta.
3. Tambahkan argumen API key: **Run → Edit Configurations… → main.dart → Additional run args**, isi:
   ```
   --dart-define-from-file=env.json
   ```
4. Nyalakan emulator dari **Device Manager** atau sambungkan HP Android (USB debugging aktif), lalu tekan **Run**.

Lewat terminal: `flutter run --dart-define-from-file=env.json`

Kalau build gagal dengan "Could not close incremental caches": project dan cache pub ada di drive berbeda (D: dan C:).
Sudah diatasi dengan `kotlin.incremental=false` di `android/gradle.properties`.

Akun dummy: **admin@jelajahriau.id** / **riau123**

Jalankan di emulator atau HP Android, bukan Chrome atau Windows, karena SQLite (favorit) hanya jalan di HP.

## Tampilan dan logo

- Gaya Material 3 Expressive dari `material_ui`, tanpa package tambahan. Seed tetap teal, warna tersier kuning Lancang Kuning (`main.dart`).
- Motif pucuk rebung, logo, dan lencana ikon: `widgets/motif_riau.dart`. Daftar bersegmen: `widgets/kartu_segmen.dart`.
- Tiap kab/kota punya ikon ciri khas sendiri: `ikonKabKota` di `widgets/kab_kota_card.dart`.
- Logo: Lancang Kuning, layar berbentuk jarum kompas (jelajah), pucuk rebung di lambung, dan ombak sungai.
  Sumber `assets/logo.svg`, versi 1024 px `assets/logo.png`, ikon Android di `android/app/src/main/res/`.

## Isi aplikasi per pertemuan

| Pertemuan | Fitur | File |
| --- | --- | --- |
| P8 | Daftar 12 kab/kota + pencarian (SearchBar), layar detail | `screens/daftar_screen.dart`, `screens/detail_screen.dart`, `widgets/kab_kota_card.dart` |
| P9 | Login akun dummy, registrasi (simulasi), validasi form | `screens/login_screen.dart`, `screens/register_screen.dart`, `widgets/password_field.dart`, `utils/validators.dart` |
| P10 | NavigationBar Jelajah/Favorit/Profil, edit nama, keluar | `screens/home_screen.dart`, `screens/favorit_screen.dart`, `screens/profil_screen.dart`, `screens/edit_profil_screen.dart` |
| P11 | Favorit di SQLite + Provider, tombol Wikipedia dan telepon | `data/db_helper.dart`, `providers/favorit_provider.dart`, `data/kontak.dart`, `<queries>` di `AndroidManifest.xml` |
| P12 | Cuaca terkini dari OpenWeather di layar detail | `models/cuaca.dart`, `services/cuaca_service.dart`, `widgets/cuaca_card.dart`, izin `INTERNET` di `AndroidManifest.xml` |

## Tantangan opsional

| Pertemuan | Tantangan | Di mana |
| --- | --- | --- |
| P8 | Tombol AppBar ganti tampilan List ↔ Grid | `daftar_screen.dart` (`GridView.builder`) |
| P8 | Pesan "Tidak ditemukan" saat pencarian kosong | `daftar_screen.dart` + `widgets/pesan_kosong.dart` |
| P9 | Ikon mata untuk lihat/sembunyikan password | `widgets/password_field.dart` |
| P9 | Error muncul begitu mulai mengetik | `autovalidateMode: AutovalidateMode.onUserInteraction` di semua Form |
| P10 | Drawer dengan menu "Tentang Aplikasi" | `home_screen.dart` (`NavigationDrawer` + `showAboutDialog`) |
| P10 | Dialog "Yakin ingin keluar?" sebelum logout | `profil_screen.dart` (`AlertDialog`) |
| P11 | Ikon hati kecil di kartu yang difavoritkan | `widgets/kab_kota_card.dart` |
| P11 | Jumlah favorit sebagai badge di tab Favorit | `home_screen.dart` (`Badge.count`) |

## Catatan P12 (keamanan dan alur)

- Key dibaca dengan `String.fromEnvironment('OWM_API_KEY')`, tidak ditulis di kode.
- `Future` cuaca dibuat di `initState`, jadi menekan ikon hati tidak memuat ulang cuaca.
- Timeout 10 detik. Pesan error: tanpa key → "API key belum diatur"; key salah → "API key salah atau belum aktif";
  tanpa internet → "Tidak ada koneksi internet"; sertifikat bermasalah → "Koneksi tidak aman, coba jaringan lain";
  balasan rusak → "Data cuaca tidak bisa dibaca". Semua dengan tombol **Coba lagi**.
- Batasan: key tetap tersimpan di dalam APK, jadi jangan pakai key berbayar.

## Catatan versi 3.50

Sejak Flutter 3.47, `package:flutter/material.dart` ditandai deprecated dan diganti `package:material_ui/material_ui.dart`.
Package `material_ui` sudah dipasang otomatis oleh `flutter create`, bukan tambahan dari saya.

## Package (dipasang dengan `flutter pub add`)

`sqflite`, `path`, `provider`, `url_launcher`, `http`

## Pengujian

```
flutter analyze   # No issues found
flutter test      # 12 tes: validator, ikon kab/kota, pencarian + List/Grid, ikon mata, drawer, dialog keluar, Cuaca.fromJson, cuaca tanpa key, Coba lagi, pesan galat cuaca
```
