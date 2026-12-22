// lib/services/cuaca_service.dart
// Mengambil cuaca terkini dari OpenWeather berdasarkan koordinat (P12).

import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/cuaca.dart';

// Key diisi saat build lewat --dart-define-from-file=env.json, tidak ditulis di kode.
// Batasannya: key tetap ikut di dalam APK, jadi jangan pakai key berbayar.
const _apiKey = String.fromEnvironment('OWM_API_KEY');

Future<Cuaca> ambilCuaca(double lat, double lon) async {
  if (_apiKey.isEmpty) throw Exception('API key belum diatur');

  final uri = Uri.https('api.openweathermap.org', '/data/2.5/weather', {
    'lat': '$lat',
    'lon': '$lon',
    'units': 'metric',
    'lang': 'id',
    'appid': _apiKey,
  });

  final http.Response respons;
  try {
    respons = await http.get(uri).timeout(const Duration(seconds: 10));
  } on TimeoutException {
    throw Exception('Koneksi terlalu lama, coba lagi');
  } on http.ClientException {
    throw Exception('Tidak ada koneksi internet');
  }

  if (respons.statusCode == 401) {
    throw Exception('API key salah atau belum aktif');
  }
  if (respons.statusCode != 200) {
    throw Exception('Gagal memuat cuaca (kode ${respons.statusCode})');
  }
  return Cuaca.fromJson(jsonDecode(respons.body) as Map<String, dynamic>);
}
