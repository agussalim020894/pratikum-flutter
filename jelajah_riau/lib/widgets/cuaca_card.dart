// lib/widgets/cuaca_card.dart
// Kartu cuaca terkini dengan 3 keadaan: loading, error, sukses (P12).

import 'package:material_ui/material_ui.dart';

import '../models/cuaca.dart';
import '../services/cuaca_service.dart';

class CuacaCard extends StatefulWidget {
  final double lat;
  final double lon;

  const CuacaCard({super.key, required this.lat, required this.lon});

  @override
  State<CuacaCard> createState() => _CuacaCardState();
}

class _CuacaCardState extends State<CuacaCard> {
  // Future disimpan di state, bukan dibuat di build: kalau layar dibangun ulang
  // (misalnya ikon hati ditekan), cuaca tidak diambil ulang.
  late Future<Cuaca> _cuaca;

  @override
  void initState() {
    super.initState();
    _cuaca = ambilCuaca(widget.lat, widget.lon);
  }

  // Pakai { }, bukan =>, karena setState tidak boleh menerima Future.
  // ignore(): galat yang datang sebelum layar digambar ulang tidak dianggap
  // galat liar; FutureBuilder tetap menampilkannya.
  void _cobaLagi() {
    setState(() {
      _cuaca = ambilCuaca(widget.lat, widget.lon)..ignore();
    });
  }

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Card.filled(
      margin: EdgeInsets.zero,
      color: skema.tertiaryContainer,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: FutureBuilder<Cuaca>(
          future: _cuaca,
          builder: (context, snapshot) {
            // 1. Loading
            if (snapshot.connectionState != ConnectionState.done) {
              return const SizedBox(
                height: 96,
                child: Center(child: LoadingIndicator()),
              );
            }
            // 2. Error: pesan singkat + tombol Coba lagi
            if (snapshot.hasError) {
              final pesan = snapshot.error.toString().replaceFirst(
                'Exception: ',
                '',
              );
              return Column(
                children: [
                  Icon(Icons.cloud_off, size: 36, color: skema.error),
                  const SizedBox(height: 8),
                  Text(pesan, textAlign: TextAlign.center),
                  const SizedBox(height: 8),
                  FilledButton.tonalIcon(
                    onPressed: _cobaLagi,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Coba lagi'),
                  ),
                ],
              );
            }
            // 3. Sukses
            final cuaca = snapshot.data!;
            return Row(
              children: [
                Image.network(
                  cuaca.urlIkon,
                  width: 72,
                  height: 72,
                  errorBuilder: (_, _, _) => const Icon(Icons.cloud, size: 56),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Cuaca sekarang', style: teks.labelMedium),
                      Text(
                        '${cuaca.suhu.round()}°C',
                        style: teks.displayMedium,
                      ),
                      Text(cuaca.deskripsi, style: teks.bodyLarge),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 16,
                        children: [
                          _Info(
                            Icons.water_drop_outlined,
                            '${cuaca.kelembapan}%',
                          ),
                          _Info(Icons.air, '${cuaca.kecepatanAngin} m/s'),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// Ikon kecil + teks (kelembapan, angin)
class _Info extends StatelessWidget {
  final IconData ikon;
  final String teks;

  const _Info(this.ikon, this.teks);

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [Icon(ikon, size: 18), const SizedBox(width: 4), Text(teks)],
  );
}
