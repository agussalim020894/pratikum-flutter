// lib/screens/daftar_screen.dart
// Daftar 12 kab/kota dengan pencarian (P8), tab Jelajah (P10).
// Tantangan P8: tombol List ↔ Grid dan pesan "Tidak ditemukan".

import 'package:material_ui/material_ui.dart';

import '../data/kab_kota_data.dart';
import '../models/kab_kota.dart';
import '../widgets/kab_kota_card.dart';
import '../widgets/motif_riau.dart';
import '../widgets/pesan_kosong.dart';

class DaftarScreen extends StatefulWidget {
  const DaftarScreen({super.key});

  @override
  State<DaftarScreen> createState() => _DaftarScreenState();
}

class _DaftarScreenState extends State<DaftarScreen> {
  String _kataKunci = '';
  bool _grid = false;

  @override
  Widget build(BuildContext context) {
    // Pencarian tidak peka huruf besar/kecil: "PEKAN" tetap menemukan Pekanbaru.
    final hasil = daftarKabKota
        .where((k) => k.nama.toLowerCase().contains(_kataKunci.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        // Membuka Drawer milik HomeScreen (tantangan P10)
        leading: IconButton(
          icon: const Icon(Icons.menu),
          tooltip: 'Menu',
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
        title: const Text('Jelajah Riau'),
        actions: [
          IconButton(
            tooltip: _grid ? 'Tampilan daftar' : 'Tampilan grid',
            icon: Icon(_grid ? Icons.view_list : Icons.grid_view),
            onPressed: () => setState(() => _grid = !_grid),
          ),
        ],
        // Pencarian menyatu dengan header hijau, ditutup motif pucuk rebung
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(92),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: SearchBar(
                  hintText: 'Cari kabupaten/kota...',
                  leading: const Icon(Icons.search),
                  elevation: const WidgetStatePropertyAll(0),
                  onChanged: (teks) => setState(() => _kataKunci = teks.trim()),
                ),
              ),
              const MotifRiau(),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${hasil.length} kabupaten/kota',
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ),
          ),
          Expanded(child: _isi(hasil)),
        ],
      ),
    );
  }

  Widget _isi(List<KabKota> hasil) {
    if (hasil.isEmpty) {
      return const PesanKosong(
        ikon: Icons.search_off,
        judul: 'Tidak ditemukan',
        keterangan: 'Coba kata kunci lain, misalnya "Siak".',
      );
    }
    // .builder: hanya membuat item yang terlihat di layar
    if (_grid) {
      return GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 220,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 1.1,
        ),
        itemCount: hasil.length,
        itemBuilder: (context, i) => KabKotaCard(kabKota: hasil[i], grid: true),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: hasil.length,
      itemBuilder: (context, i) =>
          KabKotaCard(kabKota: hasil[i], index: i, jumlah: hasil.length),
    );
  }
}
