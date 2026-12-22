// lib/screens/favorit_screen.dart
// Tab Favorit (P10), berisi data dari SQLite lewat FavoritProvider (P11).

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/kab_kota_data.dart';
import '../providers/favorit_provider.dart';
import '../widgets/kab_kota_card.dart';
import '../widgets/motif_riau.dart';
import '../widgets/pesan_kosong.dart';

class FavoritScreen extends StatelessWidget {
  const FavoritScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FavoritProvider>();
    final favorit = daftarKabKota
        .where((k) => provider.isFavorit(k.id))
        .toList();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          tooltip: 'Menu',
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
        title: const Text('Favorit'),
        bottom: const MotifRiau(),
      ),
      body: favorit.isEmpty
          ? const PesanKosong(
              ikon: Icons.favorite_border,
              judul: 'Belum ada favorit',
              keterangan: 'Tap ikon hati di halaman detail untuk menyimpan.',
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favorit.length,
              itemBuilder: (context, i) => KabKotaCard(
                kabKota: favorit[i],
                index: i,
                jumlah: favorit.length,
              ),
            ),
    );
  }
}
