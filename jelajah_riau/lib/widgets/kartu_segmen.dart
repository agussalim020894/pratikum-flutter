// lib/widgets/kartu_segmen.dart
// Satu baris dari daftar bersegmen gaya Material 3 Expressive: sudut luar
// daftar membulat besar, sudut antarbaris kecil.

import 'package:material_ui/material_ui.dart';

class KartuSegmen extends StatelessWidget {
  final int index;
  final int jumlah;
  final Widget child;

  const KartuSegmen({
    super.key,
    required this.index,
    required this.jumlah,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => Card.filled(
    margin: const EdgeInsets.symmetric(vertical: 1),
    color: Theme.of(context).colorScheme.surfaceContainer,
    clipBehavior: Clip.antiAlias,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(index == 0 ? 24 : 4),
        bottom: Radius.circular(index == jumlah - 1 ? 24 : 4),
      ),
    ),
    child: child,
  );
}
