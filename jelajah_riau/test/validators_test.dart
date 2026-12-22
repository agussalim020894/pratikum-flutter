// Kasus uji aturan validasi dari jobsheet P9.
import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_riau/utils/validators.dart';

void main() {
  test('email', () {
    expect(validasiEmail(''), 'Email wajib diisi'); // kasus 1
    expect(validasiEmail('budi'), 'Format email tidak valid'); // kasus 2
    expect(validasiEmail('admin@jelajahriau.id  '), isNull); // kasus 4
  });

  test('password', () {
    expect(validasiPassword('123'), 'Password minimal 6 karakter'); // kasus 3
    expect(validasiPassword('riau123'), isNull);
  });

  test('nama dan konfirmasi', () {
    expect(validasiNama('Al'), 'Nama minimal 3 karakter'); // kasus 8
    expect(validasiNama('Agus'), isNull);
    expect(
      validasiKonfirmasi('riau124', 'riau123'),
      'Konfirmasi password tidak sama', // kasus 9
    );
    expect(validasiKonfirmasi('riau123', 'riau123'), isNull);
  });
}
