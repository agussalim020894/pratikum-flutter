// lib/models/cuaca.dart
// Data cuaca dari OpenWeather (P12).

class Cuaca {
  final double suhu; // °C (units=metric)
  final String deskripsi; // bahasa Indonesia (lang=id)
  final String ikon; // kode ikon, misalnya "04d"
  final int kelembapan; // %
  final double kecepatanAngin; // m/s

  const Cuaca({
    required this.suhu,
    required this.deskripsi,
    required this.ikon,
    required this.kelembapan,
    required this.kecepatanAngin,
  });

  // Mengubah JSON dari API menjadi objek Cuaca.
  // Angka dibaca sebagai num lalu diubah, karena API bisa mengirim 30 atau 30.5.
  factory Cuaca.fromJson(Map<String, dynamic> json) {
    final main = json['main'] as Map<String, dynamic>;
    final weather = (json['weather'] as List).first as Map<String, dynamic>;
    final wind = json['wind'] as Map<String, dynamic>;
    return Cuaca(
      suhu: (main['temp'] as num).toDouble(),
      deskripsi: weather['description'] as String,
      ikon: weather['icon'] as String,
      kelembapan: (main['humidity'] as num).toInt(),
      kecepatanAngin: (wind['speed'] as num).toDouble(),
    );
  }

  String get urlIkon => 'https://openweathermap.org/img/wn/$ikon@2x.png';
}
