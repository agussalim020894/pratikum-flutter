// lib/screens/edit_profil_screen.dart
// Mengubah nama tampilan, lalu mengirim nama baru ke ProfilScreen (P10).

import 'package:material_ui/material_ui.dart';

import '../utils/validators.dart';
import '../widgets/motif_riau.dart';

class EditProfilScreen extends StatefulWidget {
  final String nama;

  const EditProfilScreen({super.key, required this.nama});

  @override
  State<EditProfilScreen> createState() => _EditProfilScreenState();
}

class _EditProfilScreenState extends State<EditProfilScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _namaCtrl = TextEditingController(text: widget.nama);

  @override
  void dispose() {
    _namaCtrl.dispose();
    super.dispose();
  }

  void _simpan() {
    if (_formKey.currentState?.validate() != true) return;
    // pop membawa data balik ke layar sebelumnya
    Navigator.pop(context, _namaCtrl.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profil'),
        bottom: const MotifRiau(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _namaCtrl,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: 'Nama',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: validasiNama,
                onFieldSubmitted: (_) => _simpan(),
              ),
              const SizedBox(height: 24),
              FilledButton(
                style: FilledButton.styleFrom(
                  sizeVariant: ButtonSizeVariant.medium,
                ),
                onPressed: _simpan,
                child: const Text('Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
