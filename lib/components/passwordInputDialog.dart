import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PasswordInputDialog extends StatefulWidget {
  const PasswordInputDialog({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _PasswordInputDialogState createState() => _PasswordInputDialogState();
}

class _PasswordInputDialogState extends State<PasswordInputDialog> {
  final TextEditingController _passwordController = TextEditingController();
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        'Masukkan Kata Sandi Anda untuk mengatur ulang PIN',
        style: TextStyle(fontSize: 16),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _passwordController,
            obscureText: _obscureText,
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              labelText: 'Kata Sandi',
              suffixIcon: IconButton(
                icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility),
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
              ),
            ),
          ),
        ],
      ),
      actions: [
        ElevatedButton(
          onPressed: () {
            Get.back();
          },
          child: const Text('Tidak'),
        ),
        ElevatedButton(
          onPressed: () {
            // Kode yang akan dieksekusi jika pengguna menekan tombol "Kirim"
            Get.back(result: _passwordController.text);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: MAIN_COLOR,
            textStyle: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          child: const Text(
            'Kirim',
            style: TextStyle(color: WHITE),
          ),
        )
      ],
    );
  }
}
