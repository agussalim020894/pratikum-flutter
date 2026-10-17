//membaca data dari input keyboard
// Program ini membaca input keyboard -> jalankan di TERMINAL:
//   dart ex17_baca_input.dart
// [Dart 3 / null safety] stdin.readLineSync() bertipe String? sehingga
// ditambahkan "!" (pasti tidak null) saat di-parse.
import 'dart:io';

void main(List<String> args) {
  int a;
  double b;
  String c;
  stdout.write('Masukkan bilangan bulat: ');
  a = int.parse(stdin.readLineSync()!);
  stdout.write('Masukkan bilangan riil: ');
  b = double.parse(stdin.readLineSync()!);
  stdout.write('Masukkan teks: ');
  c = stdin.readLineSync() ?? '';
  print('\n$a bertipe ${a.runtimeType.toString()}');
  print('$b bertipe ${b.runtimeType.toString()}');
  print('\'$c\' bertipe ${c.runtimeType.toString()}');
}
