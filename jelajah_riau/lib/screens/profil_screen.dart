// lib/screens/profil_screen.dart
// Tab Profil: nama tampilan, edit nama, dan keluar (P10).
// Tantangan P10: dialog konfirmasi sebelum keluar.

import 'package:material_ui/material_ui.dart';

import '../widgets/kartu_segmen.dart';
import '../widgets/motif_riau.dart';
import 'edit_profil_screen.dart';
import 'login_screen.dart';

class ProfilScreen extends StatefulWidget {
  final String email;

  const ProfilScreen({super.key, required this.email});

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  // Nama awal = bagian email sebelum @
  late String _nama = widget.email.split('@').first;

  Future<void> _editNama() async {
    // await push: tunggu nama baru yang dikirim balik lewat Navigator.pop
    final hasil = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => EditProfilScreen(nama: _nama)),
    );
    if (!mounted) return;
    if (hasil != null) setState(() => _nama = hasil); // null = pengguna batal
  }

  Future<void> _keluar() async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.logout),
        title: const Text('Keluar?'),
        content: const Text('Yakin ingin keluar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Ya, keluar'),
          ),
        ],
      ),
    );
    if (yakin != true || !mounted) return; // batal atau dialog ditutup
    // pushAndRemoveUntil: buka Login dan hapus semua layar sebelumnya
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          tooltip: 'Menu',
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
        title: const Text('Profil'),
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Header hijau menyambung dari AppBar, ditutup motif pucuk rebung
          ColoredBox(
            color: hijauRiau,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 48,
                  backgroundColor: kuningRiau,
                  foregroundColor: hijauRiau,
                  child: Text(
                    _nama[0].toUpperCase(),
                    style: teks.displaySmall?.copyWith(color: hijauRiau),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  _nama,
                  textAlign: TextAlign.center,
                  style: teks.headlineSmall?.copyWith(color: Colors.white),
                ),
                Text(
                  widget.email,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 24),
                const MotifRiau(),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                KartuSegmen(
                  index: 0,
                  jumlah: 2,
                  child: ListTile(
                    leading: const Icon(Icons.edit_outlined),
                    title: const Text('Edit nama'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: _editNama,
                  ),
                ),
                KartuSegmen(
                  index: 1,
                  jumlah: 2,
                  child: ListTile(
                    leading: Icon(Icons.logout, color: skema.error),
                    title: Text('Keluar', style: TextStyle(color: skema.error)),
                    onTap: _keluar,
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
