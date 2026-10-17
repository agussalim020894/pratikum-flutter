# Praktikum Flutter – Pemrograman Multiplatform (P01–P07)

Semua kode praktikum 1 sampai 7 sudah siap dijalankan di **VS Code**.
Kode sudah disesuaikan dengan **Flutter 3.41 / Dart 3.11** (versi yang terpasang
di `C:\flutter`). Modul aslinya ditulis untuk Dart 2.9, jadi ada sedikit
penyesuaian null safety. Penyesuaiannya ditandai komentar `[Dart 3]` di dalam kode.

## Langkah pertama

Di komputer ini **Flutter 3.41.9 sudah terpasang di `C:\flutter`**, dan semua extension VS Code
dari modul (Dart, Flutter, Flutter Widget Snippets, Awesome Flutter Snippets, [FF] Flutter Files)
serta Code Runner juga sudah terpasang. Workspace ini sudah diarahkan ke `C:\flutter`
(`dart.flutterSdkPath`), jadi cukup:

1. Buka VS Code → **File → Open Folder…** → pilih folder **`Pratikum Flutter`** ini.
2. Jalankan program sesuai petunjuk di bawah.

**`SETUP_FLUTTER.bat` (opsional, klik dua kali sekali saja)** berguna supaya perintah `flutter` dan
`dart` juga bisa dipakai di Command Prompt **di luar** VS Code. Skrip ini akan:
- memakai Flutter SDK di `C:\flutter` (di komputer lain yang belum punya Flutter, misalnya PC lab, skrip mengunduhnya ke `C:\FlutterEnv\flutter`),
- menambahkan `flutter\bin` ke PATH user,
- menjalankan `flutter --version` dan `flutter doctor`,
- memasang atau memperbarui extension VS Code di atas,
- menjalankan `flutter pub get` untuk P06 dan P07,
- membuat `P01_PengenalanDart\ex1_pertama.exe` (pengganti perintah lama `dart2native`),
- membuka folder ini di VS Code.

`00_Setup\cadangan_praktikum_P01-P07.zip` berisi salinan semua file asli. Pakai file ini kalau ada
file yang tidak sengaja rusak.

## Isi folder

| Folder | Isi |
|---|---|
| `P01_PengenalanDart` | ex1_pertama, ex2_kedua (pakai argumen), ex3_dartpad |
| `P02_DasarDart` | ex1–ex24: statement, variabel, tipe data, input keyboard |
| `P03_DasarDartLanjutan` | ex1–ex24: operator, if, switch, while, do-while, for, break/continue, exit |
| `P04_Fungsi_Eksepsi` | ex1–ex23: fungsi, parameter opsional, lambda, callback, rekursif, eksepsi |
| `P05_Kelas_Objek` | ex1–ex19 + subfolder `game`, `abstrak_interface`, `konstruktor_super`, `parameter_diabaikan` |
| `P06_DasarFlutter/flutter_test_app` | Project Flutter Job VI, sudah ditambah package `provider`, `table_calendar`, `fluttertoast` |
| `P07_Widget/widget_dasar` | Project Flutter Job VII. Setiap langkah A–G ada di `lib/langkah/`, soal evaluasi di `lib/evaluasi/` |

## Menjalankan program Dart (P01–P05)

Buka file `.dart` yang ingin dijalankan, lalu pilih salah satu cara:

- **Ctrl + Alt + N** (Code Runner, seperti di modul). Program berjalan di Terminal.
- **Run → Run Without Debugging** (Ctrl + F5), atau klik tulisan **Run** di atas `main()`.
- Lewat terminal: `cd P02_DasarDart` lalu `dart ex1_statement.dart`.

Program yang meminta input keyboard (`stdin`), misalnya `ex17_baca_input.dart`, tetap bisa
diketik di Terminal karena pengaturan workspace (`dart.cliConsole: terminal`).

Program yang butuh argumen sudah punya konfigurasi sendiri di menu **Run and Debug**:
- `P01 - ex2_kedua (dengan argumen buah)`
- `P05 - ex18 async/await (mode 1)` dan `(mode 2)`

## Menjalankan project Flutter (P06 dan P07)

1. Pilih device di pojok kanan bawah VS Code: **Chrome (web)**, **Windows (desktop)**, atau emulator Android.
2. Buka panel **Run and Debug** (Ctrl + Shift + D), pilih konfigurasi lalu tekan **F5**:
   - `P06 - Dasar Flutter (flutter_test_app)`
   - `P07 - main.dart (Action Button + Data Pengujian)`
   - `P07 A. Text Widget` … `P07 G4. Action Button`, satu konfigurasi untuk setiap langkah modul
   - `P07 Evaluasi 1/2/3`
3. Bisa juga lewat terminal, misalnya:
   ```
   cd P07_Widget\widget_dasar
   flutter run -d chrome -t lib\langkah\e_profil_polbeng.dart
   ```

## Catatan penting

- **Gambar di `P07_Widget/widget_dasar/images/` masih gambar contoh** (kotak berwarna bertuliskan
  LOGO POLBENG, KEMDIKBUD, dan VOKASI). Ganti dengan logo asli dan pakai **nama file yang sama**:
  `logo_polbeng.png`, `logo_kemdikbud.jpg`, `logo_vokasi.jpg`. Ganti juga `profil.png` dengan foto Anda.
- **Evaluasi 3** (`lib/evaluasi/eval3_profil.dart`): isi biodata Anda sendiri di bagian yang ditandai.
- Beberapa kode di modul sengaja dibuat salah untuk latihan, dan di sini sudah diperbaiki:
  - P02 `ex1_statement` (kurang titik koma), `ex4_identifier` (nama pengenal tidak valid), `ex7_variabel1` (deklarasi diringkas jadi satu baris).
  - P03 `ex9_operator_bitwise` (`']n'` diganti `'\n'`).
  - P05 `ex13`, `ex14`, `monster_ucoa.dart`: import `moster_ubur_ubur.dart` (salah ketik) diganti `monster_ubur_ubur.dart`.
- Penyesuaian untuk Dart 3:
  - `stdin.readLineSync()` sekarang bertipe `String?`, jadi ditulis `stdin.readLineSync()!`.
  - Variabel atau atribut yang boleh bernilai null ditulis dengan `?` (`int? x`). Atribut yang diisi di badan konstruktor diberi `late`.
  - `List<int>()` diganti `List<int>.empty(growable: true)`.
  - `dart2native` diganti `dart compile exe ex1_pertama.dart`.
  - Package P06 memakai versi terbaru yang cocok dengan Dart 3: `provider ^6`, `table_calendar ^3.3`, dan `fluttertoast ^9` (soal evaluasi meminta ≥ 8.0.7).
- Flutter versi baru memakai **Material 3**, sehingga AppBar tidak berwarna biru seperti gambar di modul
  (`primarySwatch` hanya berlaku di Material 2). Jika ingin tampilan persis seperti modul, tambahkan
  `useMaterial3: false,` di dalam `ThemeData(...)`.
- Di layar HP yang sempit, langkah **D1 (Row 4 tombol)** bisa memunculkan garis kuning-hitam *overflow*.
  Ini memang dibahas di modul: kecilkan `width` Container pemisahnya.
- Untuk target **Windows desktop** perlu Visual Studio dengan workload "Desktop development with C++".
  Untuk **Android** perlu Android Studio + emulator. Cara paling mudah adalah target **Chrome**.
  Jalankan `flutter doctor` untuk melihat apa yang masih kurang.
