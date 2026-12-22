// lib/widgets/motif_riau.dart
// Identitas visual Jelajah Riau: warna Lancang Kuning, motif pucuk rebung,
// logo, dan lencana ikon.

import 'package:material_ui/material_ui.dart';

const hijauRiau = Color(0xFF004D45); // sama dengan latar ikon aplikasi
const kuningRiau = Color(0xFFF6BE2C); // kuning Lancang Kuning

// Pita motif pucuk rebung (tenun Melayu) untuk tepi bawah header hijau.
// PreferredSizeWidget: bisa langsung dipasang di AppBar.bottom.
class MotifRiau extends StatelessWidget implements PreferredSizeWidget {
  const MotifRiau({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(20);

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: preferredSize, painter: const _PucukRebung());
}

class _PucukRebung extends CustomPainter {
  const _PucukRebung();

  @override
  void paint(Canvas canvas, Size size) {
    const lebar = 16.0;
    final emas = Paint()..color = kuningRiau;
    final hijau = Paint()..color = hijauRiau;
    final dasar = size.height - 3;

    Path segitiga(double tengah, double alas, double tinggi) => Path()
      ..moveTo(tengah - alas / 2, dasar)
      ..lineTo(tengah, dasar - tinggi)
      ..lineTo(tengah + alas / 2, dasar)
      ..close();

    canvas.clipRect(Offset.zero & size);
    // Digambar dari tengah ke dua sisi agar motif selalu simetris.
    for (var x = 0.0; x <= size.width / 2 + lebar; x += lebar) {
      for (final tengah in {size.width / 2 - x, size.width / 2 + x}) {
        canvas.drawPath(segitiga(tengah, lebar, 14), emas);
        canvas.drawPath(segitiga(tengah, lebar / 2, 7), hijau);
      }
    }
    canvas.drawRect(Rect.fromLTRB(0, dasar, size.width, size.height), emas);
  }

  @override
  bool shouldRepaint(_PucukRebung oldDelegate) => false;
}

// Logo Lancang Kuning berlatar hijau, untuk Drawer dan dialog Tentang.
class LogoRiau extends StatelessWidget {
  const LogoRiau({super.key});

  @override
  Widget build(BuildContext context) => Container(
    width: 48,
    height: 48,
    padding: const EdgeInsets.all(5),
    decoration: BoxDecoration(
      color: hijauRiau,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Image.asset('assets/lancang.png'),
  );
}

// Ikon di dalam bentuk bunga delapan kelopak (bentuk Material 3 Expressive).
class Lencana extends StatelessWidget {
  final IconData ikon;
  final double ukuran;
  final Color latar;
  final Color isi;

  const Lencana(
    this.ikon, {
    super.key,
    required this.ukuran,
    required this.latar,
    required this.isi,
  });

  @override
  Widget build(BuildContext context) => Container(
    width: ukuran,
    height: ukuran,
    decoration: ShapeDecoration(
      color: latar,
      shape: MaterialShapeBorder(shape: MaterialShapes.clover8Leaf),
    ),
    child: Icon(ikon, size: ukuran / 2, color: isi),
  );
}
