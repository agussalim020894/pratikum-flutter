import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'providers/favorit_provider.dart';
import 'screens/login_screen.dart';
import 'widgets/motif_riau.dart';

void main() {
  runApp(
    // P11: FavoritProvider dipasang di atas MaterialApp agar bisa dibaca
    // semua layar, lalu langsung memuat id favorit dari SQLite.
    ChangeNotifierProvider(
      create: (_) => FavoritProvider()..muat(),
      child: const JelajahRiauApp(),
    ),
  );
}

class JelajahRiauApp extends StatelessWidget {
  const JelajahRiauApp({super.key});

  // Tema Material 3 Expressive dari warna dasar teal, untuk mode terang dan
  // gelap. Warna tersier diganti kuning Lancang Kuning.
  ThemeData _tema(Brightness kecerahan) {
    final emas = ColorScheme.fromSeed(
      seedColor: kuningRiau,
      brightness: kecerahan,
    );
    final skema =
        ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: kecerahan,
        ).copyWith(
          tertiary: emas.primary,
          onTertiary: emas.onPrimary,
          tertiaryContainer: emas.primaryContainer,
          onTertiaryContainer: emas.onPrimaryContainer,
        );
    const ekspresif = StyleVariant.material3Expressive;

    return ThemeData(
      colorScheme: skema,
      typography: Typography.material2025(colorScheme: skema),
      appBarTheme: const AppBarTheme(
        backgroundColor: hijauRiau,
        foregroundColor: Colors.white,
      ),
      filledButtonTheme: const FilledButtonThemeData(variant: ekspresif),
      outlinedButtonTheme: const OutlinedButtonThemeData(variant: ekspresif),
      textButtonTheme: const TextButtonThemeData(variant: ekspresif),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // main.dart cukup berisi MaterialApp: judul, tema, dan layar awal.
    return MaterialApp(
      title: 'Jelajah Riau',
      debugShowCheckedModeBanner: false,
      theme: _tema(Brightness.light),
      darkTheme: _tema(Brightness.dark), // ikut pengaturan mode gelap HP
      home: const LoginScreen(),
    );
  }
}
