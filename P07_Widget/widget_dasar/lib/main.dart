// Praktikum 7 - Widget
// main.dart ini = hasil akhir modul (G. Action Button) + DATA PENGUJIAN:
//   - gambar baru images/logo_vokasi.jpg didaftarkan di pubspec.yaml
//   - action button baru dengan ikon jangkar (Icons.anchor)
//
// Setiap langkah praktikum (A s.d. G) juga tersedia sebagai file terpisah
// di folder lib/langkah/, dan soal evaluasi di lib/evaluasi/.
// Pilih langkah yang ingin dijalankan dari menu "Run and Debug" di VS Code.
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Pita "DEBUG" di pojok kanan atas disembunyikan agar tombol ke-3
      // (ikon jangkar / Icons.anchor) tidak tertutup.
      debugShowCheckedModeBanner: false,
      title: 'Action Button App',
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
  String fileName = 'images/logo_kemdikbud.jpg';

  void selectImage(int index) {
    setState(() {
      switch (index) {
        case 0:
          fileName = 'images/logo_kemdikbud.jpg';
          break;
        case 1:
          fileName = 'images/logo_polbeng.png';
          break;
        case 2:
          fileName = 'images/logo_vokasi.jpg';
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demo Action Button'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.laptop),
            onPressed: () {
              selectImage(0);
            },
          ),
          IconButton(
            icon: const Icon(Icons.account_balance),
            onPressed: () {
              selectImage(1);
            },
          ),
          IconButton(
            icon: const Icon(Icons.anchor),
            onPressed: () {
              selectImage(2);
            },
          ),
        ],
      ),
      body: ListView(
        children: <Widget>[
          Image.asset(
            fileName,
            height: 350.0,
            fit: BoxFit.fill,
          ),
        ],
      ),
    );
  }
}
