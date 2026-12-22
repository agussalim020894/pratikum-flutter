// lib/screens/detail_screen.dart
// Detail satu kab/kota (P8), tombol favorit (P11), Wikipedia dan telepon (P11),
// dan cuaca terkini (P12).

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/kontak.dart';
import '../models/kab_kota.dart';
import '../providers/favorit_provider.dart';
import '../widgets/cuaca_card.dart';
import '../widgets/kab_kota_card.dart';
import '../widgets/kartu_segmen.dart';
import '../widgets/motif_riau.dart';

class DetailScreen extends StatelessWidget {
  final KabKota kabKota;

  const DetailScreen({super.key, required this.kabKota});

  // Buka aplikasi lain lewat url_launcher; jika gagal, beri tahu lewat SnackBar.
  Future<void> _buka(
    BuildContext context,
    Uri uri,
    String pesanGagal, {
    LaunchMode mode = LaunchMode.platformDefault,
  }) async {
    final berhasil = await launchUrl(uri, mode: mode);
    if (!berhasil && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(pesanGagal)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    // watch: ikon hati ikut berubah saat data favorit berubah.
    final favorit = context.watch<FavoritProvider>().isFavorit(kabKota.id);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Header hijau yang mengecil menjadi AppBar saat digulir
          SliverAppBar(
            pinned: true,
            expandedHeight: 260,
            backgroundColor: hijauRiau,
            foregroundColor: Colors.white,
            bottom: const MotifRiau(),
            actions: [
              IconButton(
                tooltip: favorit ? 'Hapus dari favorit' : 'Tambah ke favorit',
                icon: Icon(favorit ? Icons.favorite : Icons.favorite_border),
                // read: hanya menjalankan aksi, tidak perlu mendengarkan perubahan.
                onPressed: () =>
                    context.read<FavoritProvider>().toggle(kabKota.id),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              // 16 (bawaan) + tinggi motif pucuk rebung
              titlePadding: const EdgeInsets.only(bottom: 36),
              title: Text(
                kabKota.nama,
                style: const TextStyle(color: Colors.white),
              ),
              background: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 84),
                  child: Center(
                    child: Lencana(
                      ikonKabKota(kabKota),
                      ukuran: 144,
                      latar: kuningRiau,
                      isi: hijauRiau,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList.list(
              children: [
                Text(kabKota.namaLengkap, style: teks.headlineSmall),
                const SizedBox(height: 12),
                // Card info: ibu kota dan koordinat
                KartuSegmen(
                  index: 0,
                  jumlah: 2,
                  child: ListTile(
                    leading: const Icon(Icons.account_balance),
                    title: const Text('Ibu kota'),
                    subtitle: Text(kabKota.ibukota),
                  ),
                ),
                KartuSegmen(
                  index: 1,
                  jumlah: 2,
                  child: ListTile(
                    leading: const Icon(Icons.place),
                    title: const Text('Koordinat'),
                    subtitle: Text(
                      '${kabKota.lat.toStringAsFixed(4)}, '
                      '${kabKota.lon.toStringAsFixed(4)}',
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // P12: cuaca di bawah Card info
                CuacaCard(lat: kabKota.lat, lon: kabKota.lon),
                const SizedBox(height: 16),
                Text('Tentang', style: teks.titleMedium),
                const SizedBox(height: 4),
                Text(kabKota.deskripsi, style: teks.bodyLarge),
                const SizedBox(height: 24),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    sizeVariant: ButtonSizeVariant.medium,
                  ),
                  icon: const Icon(Icons.public),
                  label: const Text('Baca di Wikipedia'),
                  onPressed: () => _buka(
                    context,
                    Uri.https(
                      'id.wikipedia.org',
                      '/wiki/${kabKota.namaLengkap.replaceAll(' ', '_')}',
                    ),
                    'Tidak bisa membuka Wikipedia',
                    mode: LaunchMode.externalApplication,
                  ),
                ),
                const SizedBox(height: 8),
                // tel: hanya membuka aplikasi telepon dengan nomor terisi,
                // tidak langsung menelepon (tanpa permission CALL_PHONE).
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    sizeVariant: ButtonSizeVariant.medium,
                  ),
                  icon: const Icon(Icons.phone),
                  label: const Text('Telepon'),
                  onPressed: () => _buka(
                    context,
                    Uri(scheme: 'tel', path: nomorContoh),
                    'Tidak bisa membuka aplikasi telepon',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
