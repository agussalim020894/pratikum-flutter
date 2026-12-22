// lib/widgets/kab_kota_card.dart
// Satu item kab/kota (P10: dipisah agar dipakai di Daftar dan Favorit).
// grid = true untuk tampilan GridView (tantangan P8).
// index dan jumlah = posisi di daftar, untuk sudut kartu bersegmen.

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/kab_kota.dart';
import '../providers/favorit_provider.dart';
import '../screens/detail_screen.dart';
import 'kartu_segmen.dart';
import 'motif_riau.dart';

// Warna aksen tiap kab/kota, bergantian dari tema agar tetap serasi di mode gelap.
(Color latar, Color isi) warnaKabKota(ColorScheme skema, int id) =>
    switch (id % 3) {
      0 => (skema.tertiaryContainer, skema.onTertiaryContainer),
      1 => (skema.primaryContainer, skema.onPrimaryContainer),
      _ => (skema.secondaryContainer, skema.onSecondaryContainer),
    };

// Ikon ciri khas tiap daerah, mengikuti deskripsi di kab_kota_data.dart.
IconData ikonKabKota(KabKota k) => switch (k.id) {
  1 => Icons.location_city, // ibu kota provinsi
  2 => Icons.oil_barrel, // industri minyak
  3 => Icons.sailing, // pesisir Selat Malaka
  4 => Icons.castle, // Istana Siak
  5 => Icons.temple_buddhist, // Candi Muara Takus
  6 => Icons.surfing, // gelombang Bono
  7 => Icons.local_fire_department, // Bakar Tongkang
  8 => Icons.mosque, // Negeri Seribu Suluk
  9 => Icons.rowing, // Pacu Jalur
  10 => Icons.forest, // Bukit Tiga Puluh
  11 => Icons.water, // Negeri Seribu Parit
  12 => Icons.grass, // penghasil sagu
  _ => Icons.landscape,
};

class KabKotaCard extends StatelessWidget {
  final KabKota kabKota;
  final bool grid;
  final int index;
  final int jumlah;

  const KabKotaCard({
    super.key,
    required this.kabKota,
    this.grid = false,
    this.index = 0,
    this.jumlah = 1,
  });

  // push: Detail ditumpuk di atas daftar sambil membawa kabKota
  void _bukaDetail(BuildContext context) => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => DetailScreen(kabKota: kabKota)),
  );

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final (latar, isi) = warnaKabKota(skema, kabKota.id);
    // Tantangan P11: hati kecil untuk kab/kota yang sudah difavoritkan
    final favorit = context.watch<FavoritProvider>().isFavorit(kabKota.id);
    final hati = Icon(
      Icons.favorite,
      size: 18,
      color: skema.error,
      semanticLabel: 'Favorit',
    );

    if (grid) {
      return KartuSegmen(
        index: 0,
        jumlah: 1,
        child: InkWell(
          onTap: () => _bukaDetail(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: ColoredBox(
                  color: latar,
                  child: Stack(
                    children: [
                      Center(
                        child: Lencana(
                          ikonKabKota(kabKota),
                          ukuran: 72,
                          latar: isi,
                          isi: latar,
                        ),
                      ),
                      if (favorit) Positioned(top: 8, right: 8, child: hati),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      kabKota.nama,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    Text(
                      kabKota.jenis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return KartuSegmen(
      index: index,
      jumlah: jumlah,
      child: ListTile(
        contentPadding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
        leading: Lencana(
          ikonKabKota(kabKota),
          ukuran: 48,
          latar: latar,
          isi: isi,
        ),
        title: Text(kabKota.nama),
        subtitle: Text('${kabKota.jenis} • ${kabKota.ibukota}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [if (favorit) hati, const Icon(Icons.chevron_right)],
        ),
        onTap: () => _bukaDetail(context),
      ),
    );
  }
}
