// Praktikum 1 - Membuat Aplikasi Dart Menggunakan Visual Studio Code
// Jalankan : dart ex2_kedua.dart Apel Durian Dendan Mangga
// (atau pilih konfigurasi "P01 - ex2_kedua (dengan argumen)" di menu Run and Debug VS Code)
void main(List<String> args) {
  if (args.isEmpty) {
    print('Tidak ada argumen. Coba: dart ex2_kedua.dart Apel Durian Dendan Mangga');
  }
  for (String buah in args) {
    print(buah);
  }
}
