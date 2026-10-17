//penerapan operator relasional
// Program membaca input keyboard -> jalankan di TERMINAL.
// [Dart 3] stdin.readLineSync() bertipe String?, jadi ditambahkan "!".
import 'dart:io';

void main(List<String> args) {
  double a, b;
  stdout.write('Masukkan nilai a: ');
  a = double.parse(stdin.readLineSync()!);

  do {
    stdout.write('Masukkan nilai b: ');
    b = double.parse(stdin.readLineSync()!);

    if (b == 0.0) {
      print('SALAH: Nilai b tidak boleh nol.');
    }
  } while (b == 0.0);

  print('$a / $b: ${a / b}');
}
