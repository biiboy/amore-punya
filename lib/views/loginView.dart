import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/components/style.dart';
import 'package:amore_hris_android/configs/api.config.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../controllers/loginController.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    var c = controller;
    return Obx(
      () => Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          systemOverlayStyle: SystemUiOverlayStyle.dark,
          backgroundColor: Colors.transparent,
          elevation: 0,
          surfaceTintColor: Colors.white,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 32.0),
                Center(
                  child: Image.asset(
                    'images/login.jpg', // Ganti dengan ilustrasi aset Anda
                    height: MediaQuery.of(context).size.width * 0.6,
                  ),
                ),
                const SizedBox(height: 12.0),
                // Teks Sambutan
                const Text(
                  "Halo,\nSelamat Datang Kembali!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8.0),

                const SizedBox(height: 32.0),
                TextField(
                  controller: c.emailController,
                  //obscureText: true,
                  //obscuringCharacter: '-',
                  onChanged: c.changeText,
                  decoration: formStyle(label: "Masukkan Email Anda"),
                ),
                const SizedBox(height: 16.0),
                // Input Kata Sandi
                TextField(
                  controller: c.passwordController,
                  onChanged: c.changeText,
                  obscureText: c.showPassword.value,
                  decoration: formStyle(
                    label: "Masukkan Sandi Anda",
                    suffixIcon: IconButton(
                      onPressed: () {
                        c.showPassword(!c.showPassword.value);
                      },
                      icon: Icon(c.showPassword.value
                          ? Icons.visibility_off
                          : Icons.visibility),
                    ),
                  ),
                ),
                const SizedBox(height: 16.0),
                // Teks Lupa Kata Sandi
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: c.forgotPassword,
                    child: const Text(
                      "Lupa kata sandi?",
                      style: TextStyle(color: MAIN_COLOR),
                    ),
                  ),
                ),
                const SizedBox(height: 24.0),
                LoadButton(
                    onTap: c.allowButton.value ? c.login : null,
                    loading: c.bloading.value,
                    text: "MASUK"),
                const SizedBox(height: 16.0),
                Text(
                  "Version ${c.version.value} $VERSION",
                  style: const TextStyle(
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
