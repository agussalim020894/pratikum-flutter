// lib/widgets/password_field.dart
// Isian password dengan ikon mata untuk menampilkan/menyembunyikan (tantangan P9).

import 'package:material_ui/material_ui.dart';

class PasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final FormFieldValidator<String> validator;
  final TextInputAction? textInputAction;

  const PasswordField({
    super.key,
    required this.controller,
    required this.validator,
    this.label = 'Password',
    this.textInputAction,
  });

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _tersembunyi = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _tersembunyi,
      textInputAction: widget.textInputAction,
      decoration: InputDecoration(
        labelText: widget.label,
        prefixIcon: const Icon(Icons.lock_outline),
        suffixIcon: IconButton(
          tooltip: _tersembunyi ? 'Tampilkan password' : 'Sembunyikan password',
          icon: Icon(_tersembunyi ? Icons.visibility : Icons.visibility_off),
          onPressed: () => setState(() => _tersembunyi = !_tersembunyi),
        ),
      ),
      validator: widget.validator,
    );
  }
}
