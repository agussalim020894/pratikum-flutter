// lib/utils/validators.dart
// Fungsi validasi form (P9). Aturan emas: kembalikan null jika isian benar,
// dan teks pesan error jika salah.

final _polaEmail = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

String? validasiEmail(String? value) {
  // trim(): spasi di awal/akhir diabaikan (kasus uji P9 no. 4)
  final email = value?.trim() ?? '';
  if (email.isEmpty) return 'Email wajib diisi';
  if (!_polaEmail.hasMatch(email)) return 'Format email tidak valid';
  return null;
}

String? validasiPassword(String? value) {
  if (value == null || value.isEmpty) return 'Password wajib diisi';
  if (value.length < 6) return 'Password minimal 6 karakter';
  return null;
}

String? validasiNama(String? value) {
  final nama = value?.trim() ?? '';
  if (nama.isEmpty) return 'Nama wajib diisi';
  if (nama.length < 3) return 'Nama minimal 3 karakter';
  return null;
}

String? validasiKonfirmasi(String? value, String password) {
  if (value != password) return 'Konfirmasi password tidak sama';
  return null;
}
