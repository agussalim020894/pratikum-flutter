// lib/screens/login_screen.dart
// Layar login dengan akun dummy (P9). Login benar → HomeScreen (P10).

import 'package:material_ui/material_ui.dart';

import '../utils/validators.dart';
import '../widgets/motif_riau.dart';
import '../widgets/password_field.dart';
import 'home_screen.dart';
import 'register_screen.dart';

// Akun dummy dari jobsheet P9
const _emailDummy = 'admin@jelajahriau.id';
const _passwordDummy = 'riau123';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    // Controller dibuat sendiri, jadi harus dibuang sendiri.
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _masuk() async {
    if (_formKey.currentState?.validate() != true) return;

    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1)); // simulasi proses login
    if (!mounted) return; // layar bisa saja sudah ditutup selama menunggu

    final email = _emailCtrl.text.trim();
    if (email == _emailDummy && _passCtrl.text == _passwordDummy) {
      // pushReplacement: Login diganti Home, jadi back tidak kembali ke Login.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeScreen(email: email)),
      );
    } else {
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email atau password salah')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      // AppBar tanpa tinggi: hanya mewarnai area status bar
      appBar: AppBar(toolbarHeight: 0),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _header(teks),
            Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 420),
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  // Tantangan P9: pesan error muncul begitu pengguna mulai mengetik
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        controller: _emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          prefixIcon: Icon(Icons.email_outlined),
                        ),
                        validator: validasiEmail,
                      ),
                      const SizedBox(height: 16),
                      PasswordField(
                        controller: _passCtrl,
                        validator: validasiPassword,
                      ),
                      const SizedBox(height: 24),
                      // Tombol nonaktif (onPressed null) selama loading.
                      FilledButton(
                        style: FilledButton.styleFrom(
                          sizeVariant: ButtonSizeVariant.medium,
                        ),
                        onPressed: _loading ? null : _masuk,
                        child: _loading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: LoadingIndicator(),
                              )
                            : const Text('Masuk'),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: _loading
                            ? null
                            : () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const RegisterScreen(),
                                ),
                              ),
                        child: const Text('Belum punya akun? Daftar'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Logo dan nama aplikasi di atas latar hijau, ditutup motif pucuk rebung
  Widget _header(TextTheme teks) => ColoredBox(
    color: hijauRiau,
    child: Column(
      children: [
        const SizedBox(height: 16),
        Image.asset('assets/lancang.png', height: 136),
        const SizedBox(height: 8),
        Text(
          'Jelajah Riau',
          style: teks.headlineLarge?.copyWith(color: Colors.white),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(24, 4, 24, 16),
          child: Text(
            'Kenali 12 kabupaten/kota di Bumi Lancang Kuning',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),
        ),
        const MotifRiau(),
      ],
    ),
  );
}
