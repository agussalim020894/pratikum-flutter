// lib/screens/home_screen.dart
// Menu bawah 3 tab: Jelajah, Favorit, Profil (P10).
// Tantangan: Drawer "Tentang Aplikasi" (P10) dan badge jumlah favorit (P11).

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/favorit_provider.dart';
import '../widgets/motif_riau.dart';
import 'daftar_screen.dart';
import 'favorit_screen.dart';
import 'profil_screen.dart';

class HomeScreen extends StatefulWidget {
  final String email;

  const HomeScreen({super.key, required this.email});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  void _tentangAplikasi() {
    Navigator.pop(context); // tutup Drawer dulu
    showAboutDialog(
      context: context,
      applicationName: 'Jelajah Riau',
      applicationVersion: '1.0.0',
      applicationIcon: const LogoRiau(),
      children: const [
        Text(
          'Aplikasi pengenalan 12 kabupaten/kota di Provinsi Riau: '
          'daftar, detail, favorit, dan cuaca terkini.\n\n'
          'Proyek mata kuliah Pemrograman Multiplatform, P8–P12.',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final jumlahFavorit = context.watch<FavoritProvider>().jumlah;

    // Badge angka di ikon Favorit, disembunyikan saat 0
    Widget ikonFavorit(IconData ikon) => Badge.count(
      count: jumlahFavorit,
      isLabelVisible: jumlahFavorit > 0,
      child: Icon(ikon),
    );

    return Scaffold(
      drawer: NavigationDrawer(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 24, 16, 16),
            child: Row(
              children: [
                const LogoRiau(),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Jelajah Riau',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text(widget.email, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(indent: 28, endIndent: 28),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 28),
            leading: const Icon(Icons.info_outline),
            title: const Text('Tentang Aplikasi'),
            onTap: _tentangAplikasi,
          ),
        ],
      ),
      // IndexedStack menjaga isi tab (teks pencarian, nama profil) saat pindah tab.
      body: IndexedStack(
        index: _index,
        children: [
          const DaftarScreen(),
          const FavoritScreen(),
          ProfilScreen(email: widget.email),
        ],
      ),
      // NavigationBar: menu bawah gaya Material 3
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Jelajah',
          ),
          NavigationDestination(
            icon: ikonFavorit(Icons.favorite_border),
            selectedIcon: ikonFavorit(Icons.favorite),
            label: 'Favorit',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
