// Praktikum 7 - F. Mengatur Jarak Komponen: EdgeInsets.only()
// Jalankan: flutter run -t lib/langkah/f2_edgeinsets_only.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EdgeInsets.only App',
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Metode EdgeInsets.only'),
      ),
      body: Row(
        children: <Widget>[
          Expanded(
            child: Container(
              color: Colors.tealAccent,
              margin: const EdgeInsets.only(
                top: 50.0,
              ),
              padding: const EdgeInsets.only(
                left: 70.0,
                right: 10.0,
              ),
              child: ElevatedButton(
                child: const Text('Button'),
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}
