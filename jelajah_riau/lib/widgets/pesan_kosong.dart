// lib/widgets/pesan_kosong.dart
// Tampilan saat daftar kosong: hasil cari kosong, favorit kosong.

import 'package:material_ui/material_ui.dart';

import 'motif_riau.dart';

class PesanKosong extends StatelessWidget {
  final IconData ikon;
  final String judul;
  final String keterangan;

  const PesanKosong({
    super.key,
    required this.ikon,
    required this.judul,
    required this.keterangan,
  });

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lencana(
              ikon,
              ukuran: 112,
              latar: skema.tertiaryContainer,
              isi: skema.onTertiaryContainer,
            ),
            const SizedBox(height: 20),
            Text(judul, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              keterangan,
              textAlign: TextAlign.center,
              style: TextStyle(color: skema.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
