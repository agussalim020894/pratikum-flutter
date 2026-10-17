// Praktikum 7 - Evaluasi 3
// Menampilkan gambar profil dan biodata diri.
// GANTI data di bawah ini dengan biodata Anda sendiri, dan ganti file
// images/profil.png dengan foto Anda (nama file tetap profil.png).
// Jalankan: flutter run -t lib/evaluasi/eval3_profil.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Saya',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const Home(),
    );
  }
}

class Home extends StatelessWidget {
  const Home({Key? key}) : super(key: key);

  // ===== Ubah biodata di sini =====
  final String namaLengkap = 'Nama Lengkap Anda';
  final String ttl = 'Bengkalis, 1 Januari 2005';
  final String email = 'email@contoh.com';
  final String noHp = '0812-3456-7890';
  final String hobby = 'Membaca, Coding';
  // ================================

  Widget barisBiodata(IconData ikon, String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 16.0),
      child: Row(
        children: <Widget>[
          Icon(ikon, color: Colors.blue),
          Container(width: 10.0),
          SizedBox(
            width: 140.0,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Text(
              ': $nilai',
              style: const TextStyle(fontSize: 16.0),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Evaluasi 3 - Profil Saya'),
      ),
      body: ListView(
        children: <Widget>[
          Container(height: 20.0),
          Center(
            child: ClipOval(
              child: Image.asset(
                'images/profil.png',
                height: 160.0,
                width: 160.0,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(height: 20.0),
          barisBiodata(Icons.person, 'Nama Lengkap', namaLengkap),
          barisBiodata(Icons.cake, 'Tempat, Tgl Lahir', ttl),
          barisBiodata(Icons.email, 'Email', email),
          barisBiodata(Icons.phone, 'Nomor HP', noHp),
          barisBiodata(Icons.favorite, 'Hobby', hobby),
        ],
      ),
    );
  }
}
