// lib/data/db_helper.dart
// Penyimpanan id favorit di SQLite (P11). Yang disimpan hanya id;
// data lengkap kab/kota tetap diambil dari daftarKabKota.

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  DbHelper._();
  static final instance = DbHelper._();

  // Database dibuka sekali saja: panggilan berikutnya memakai Future yang sama.
  Future<Database>? _db;
  Future<Database> get _database => _db ??= _buka();

  Future<Database> _buka() async {
    final lokasi = join(await getDatabasesPath(), 'jelajah_riau.db');
    return openDatabase(
      lokasi,
      version: 1,
      onCreate: (db, version) =>
          db.execute('CREATE TABLE favorit (id INTEGER PRIMARY KEY)'),
    );
  }

  Future<List<int>> semuaId() async {
    final db = await _database;
    final baris = await db.query('favorit');
    return baris.map((b) => b['id'] as int).toList();
  }

  Future<void> tambah(int id) async {
    final db = await _database;
    // ignore: id yang sudah ada tidak membuat error atau data dobel
    await db.insert('favorit', {
      'id': id,
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
  }

  Future<void> hapus(int id) async {
    final db = await _database;
    // whereArgs: nilai dikirim terpisah, bukan digabung ke teks SQL
    await db.delete('favorit', where: 'id = ?', whereArgs: [id]);
  }
}
