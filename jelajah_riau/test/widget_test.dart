// Uji tampilan P8–P12 tanpa SQLite (muat() tidak dipanggil di flutter test).
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:jelajah_riau/data/kab_kota_data.dart';
import 'package:jelajah_riau/models/cuaca.dart';
import 'package:jelajah_riau/providers/favorit_provider.dart';
import 'package:jelajah_riau/screens/daftar_screen.dart';
import 'package:jelajah_riau/screens/login_screen.dart';
import 'package:jelajah_riau/services/cuaca_service.dart';
import 'package:jelajah_riau/widgets/cuaca_card.dart';
import 'package:jelajah_riau/widgets/kab_kota_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

// Membungkus layar dengan FavoritProvider, seperti di main.dart
Widget app(Widget layar) => ChangeNotifierProvider(
  create: (_) => FavoritProvider(),
  child: MaterialApp(home: layar),
);

void main() {
  testWidgets('P8: pencarian, Tidak ditemukan, dan List/Grid', (tester) async {
    await tester.pumpWidget(app(const DaftarScreen()));
    expect(find.text('12 kabupaten/kota'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'kam');
    await tester.pump();
    expect(find.byType(KabKotaCard), findsOneWidget);
    expect(find.text('Kampar'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'PEKAN');
    await tester.pump();
    expect(find.text('Pekanbaru'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'xyz');
    await tester.pump();
    expect(find.byType(KabKotaCard), findsNothing);
    expect(find.text('Tidak ditemukan'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '');
    await tester.tap(find.byTooltip('Tampilan grid'));
    await tester.pump();
    expect(find.byType(GridView), findsOneWidget);
    await tester.tap(find.byTooltip('Tampilan daftar'));
    await tester.pump();
    expect(find.byType(GridView), findsNothing);
  });

  testWidgets('P9: pesan error dan ikon mata', (tester) async {
    await tester.pumpWidget(app(const LoginScreen()));
    await tester.tap(find.text('Masuk'));
    await tester.pump();
    expect(find.text('Email wajib diisi'), findsOneWidget);
    expect(find.text('Password wajib diisi'), findsOneWidget);

    bool tersembunyi() =>
        tester.widget<TextField>(find.byType(TextField).at(1)).obscureText;
    expect(tersembunyi(), isTrue);
    await tester.tap(find.byTooltip('Tampilkan password'));
    await tester.pump();
    expect(tersembunyi(), isFalse);
  });

  testWidgets('P9: password salah menampilkan SnackBar', (tester) async {
    await tester.pumpWidget(app(const LoginScreen()));
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'admin@jelajahriau.id',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'salah123');
    await tester.tap(find.text('Masuk'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(find.text('Email atau password salah'), findsOneWidget);
  });

  testWidgets('P10: login, drawer, edit nama, konfirmasi keluar', (
    tester,
  ) async {
    await tester.pumpWidget(app(const LoginScreen()));
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'admin@jelajahriau.id ',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'riau123');
    await tester.tap(find.text('Masuk'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsOneWidget);

    // Drawer → Tentang Aplikasi
    await tester.tap(find.byTooltip('Menu').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tentang Aplikasi'));
    await tester.pumpAndSettle();
    expect(find.text('1.0.0'), findsOneWidget);
    await tester.tap(find.text('Close').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Favorit'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada favorit'), findsOneWidget);

    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit nama'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Budi');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();
    expect(find.text('Budi'), findsOneWidget);

    // Batal: tetap di Profil
    await tester.tap(find.text('Keluar'));
    await tester.pumpAndSettle();
    expect(find.text('Yakin ingin keluar?'), findsOneWidget);
    await tester.tap(find.text('Batal'));
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsOneWidget);

    // Ya, keluar: kembali ke Login dan Home hilang
    await tester.tap(find.text('Keluar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ya, keluar'));
    await tester.pumpAndSettle();
    expect(find.text('Belum punya akun? Daftar'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  test('Setiap kab/kota punya ikon ciri khas sendiri', () {
    final ikon = daftarKabKota.map(ikonKabKota).toSet();
    expect(ikon.length, daftarKabKota.length);
    expect(ikon, isNot(contains(Icons.landscape))); // ikon cadangan
  });

  test('P12: Cuaca.fromJson', () {
    final cuaca = Cuaca.fromJson({
      'weather': [
        {'description': 'awan mendung', 'icon': '04d'},
      ],
      'main': {'temp': 30, 'humidity': 74},
      'wind': {'speed': 2.57},
    });
    expect(cuaca.suhu, 30.0);
    expect(cuaca.deskripsi, 'awan mendung');
    expect(cuaca.kelembapan, 74);
    expect(cuaca.kecepatanAngin, 2.57);
    expect(cuaca.urlIkon, 'https://openweathermap.org/img/wn/04d@2x.png');
  });

  testWidgets('P12: tanpa API key tampil pesan, tidak crash', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: CuacaCard(lat: 0.5, lon: 101.4))),
    );
    await tester.pump();
    expect(find.text('API key belum diatur'), findsOneWidget);
    expect(find.text('Coba lagi'), findsOneWidget);
  });

  testWidgets('P12: Coba lagi memuat ulang cuaca', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: CuacaCard(lat: 0.5, lon: 101.4))),
    );
    await tester.pump();
    await tester.tap(find.text('Coba lagi'));
    await tester.pump();
    expect(find.text('Coba lagi'), findsNothing); // sedang loading lagi
    await tester.pump();
    expect(find.text('Coba lagi'), findsOneWidget);
  });

  test('P12: galat cuaca memakai pesan yang mudah dibaca', () async {
    Future<String> galat(MockClientHandler balasan) => http.runWithClient(
      () => ambilCuaca(
        0.5,
        101.4,
        apiKey: 'uji',
      ).then((_) => 'tidak ada galat', onError: (Object e) => e.toString()),
      () => MockClient(balasan),
    );

    expect(
      await galat((_) async => throw const HandshakeException('CERT')),
      'Exception: Koneksi tidak aman, coba jaringan lain',
    );
    const rusak = 'Exception: Data cuaca tidak bisa dibaca';
    for (final isi in ['<html>login wifi</html>', '{}', '{"weather":[]}']) {
      expect(await galat((_) async => http.Response(isi, 200)), rusak);
    }
  });
}
