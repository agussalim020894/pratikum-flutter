// Praktikum 6 - Dasar-Dasar Flutter
// A. Memahami Struktur Kode Dasar Aplikasi Flutter
//
// Jalankan: buka folder ini di VS Code lalu tekan F5,
// atau di terminal: flutter run   (pilih Chrome / Windows / emulator Android)
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter ',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('TI-RPL'),
        ),
        body: const Center(
          child: Text(
            'Competence for competition!',
            textDirection: TextDirection.ltr,
          ),
        ),
      ),
    );
  }
}
