// lib/providers/favorit_provider.dart
// State favorit yang dibagi ke banyak layar (P11).

import 'package:flutter/foundation.dart';

import '../data/db_helper.dart';

class FavoritProvider extends ChangeNotifier {
  final Set<int> _ids = {};

  bool isFavorit(int id) => _ids.contains(id);

  // Dipakai badge di tab Favorit (tantangan P11)
  int get jumlah => _ids.length;

  // Dipanggil sekali saat aplikasi dibuka: ambil id favorit dari SQLite.
  Future<void> muat() async {
    final ids = await DbHelper.instance.semuaId();
    _ids
      ..clear()
      ..addAll(ids);
    notifyListeners();
  }

  // Tampilan diperbarui dulu, lalu perubahan disimpan ke SQLite.
  Future<void> toggle(int id) async {
    if (_ids.remove(id)) {
      notifyListeners();
      await DbHelper.instance.hapus(id);
    } else {
      _ids.add(id);
      notifyListeners();
      await DbHelper.instance.tambah(id);
    }
  }
}
