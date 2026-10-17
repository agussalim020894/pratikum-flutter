// Praktikum 7 - Evaluasi 2
// Menampilkan deskripsi hari sesuai tombol yang diklik.
// Jalankan: flutter run -t lib/evaluasi/eval2_deskripsi_hari.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Deskripsi Hari',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  HomeState createState() => HomeState();
}

class HomeState extends State<Home> {
  final Map<String, String> deskripsiHari = const {
    'Senin': 'Hari yang luar biasa untuk memulai pekerjaanmu.',
    'Selasa': 'Tetap semangat mengerjakan tugas.',
    'Rabu': 'Selalu bahagia dan bersyukur dengan apa yang telah diperoleh.',
    'Kamis': 'Kerja keras untuk menggapai cita-cita.',
    'Jumat': 'Jangan lupa untuk beribadah.',
    'Sabtu': 'Selamat weekend.',
    'Minggu': 'Manfaatkan hari minggumu untuk istrahat.',
  };

  String hari = '';
  String deskripsi = 'Silakan klik salah satu tombol hari.';

  void pilihHari(String namaHari) {
    setState(() {
      hari = namaHari;
      deskripsi = deskripsiHari[namaHari]!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Evaluasi 2 - Deskripsi Hari'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              alignment: WrapAlignment.center,
              children: <Widget>[
                for (String namaHari in deskripsiHari.keys)
                  ElevatedButton(
                    child: Text(namaHari),
                    onPressed: () {
                      pilihHari(namaHari);
                    },
                  ),
              ],
            ),
            Container(
              height: 30.0,
            ),
            Text(
              hari,
              style: const TextStyle(
                fontSize: 26.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            Container(
              height: 10.0,
            ),
            Text(
              deskripsi,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20.0),
            ),
          ],
        ),
      ),
    );
  }
}
