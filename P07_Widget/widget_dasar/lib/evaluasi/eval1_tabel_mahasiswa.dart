// Praktikum 7 - Evaluasi 1
// Menampilkan data mahasiswa menggunakan Row dan Column.
// Jalankan: flutter run -t lib/evaluasi/eval1_tabel_mahasiswa.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Data Mahasiswa',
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

  static const List<List<String>> data = [
    ['No', 'NIM', 'NAMA'],
    ['1', '1106315', 'Depandi Enda'],
    ['2', '1106316', 'Budi Handoyo'],
  ];

  Widget sel(String teks, double lebar, {bool header = false}) {
    return Container(
      width: lebar,
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: header ? Colors.blue.shade100 : null,
        border: Border.all(color: Colors.black26),
      ),
      child: Text(
        teks,
        style: TextStyle(
          fontSize: 16.0,
          fontWeight: header ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Evaluasi 1 - Data Mahasiswa'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            for (int i = 0; i < data.length; i++)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  sel(data[i][0], 50.0, header: i == 0),
                  sel(data[i][1], 110.0, header: i == 0),
                  sel(data[i][2], 160.0, header: i == 0),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
