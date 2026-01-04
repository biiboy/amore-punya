import 'dart:ffi';

import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/components/style.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/controllers/document/documentFormController.dart';
import 'package:amore_hris_android/controllers/password/emailPasswordController.dart';
import 'package:amore_hris_android/controllers/password/otpPasswordController.dart';
import 'package:amore_hris_android/controllers/password/resetPasswordController.dart';
import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';

class ResetPasswordView extends GetView<ResetPasswordController> {
  const ResetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    var c = controller;

    return Obx(() => LoadingOverlay(
        opacity: 0.5,
        color: GRAY6,
        isLoading: c.loadingMessage.value != "",
        progressIndicator: overlayLoading(text: c.loadingMessage.value),
        child: Scaffold(
          appBar: AppBar(
            surfaceTintColor: Colors.white,
            backgroundColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
            elevation: 0,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: c.formKey,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(
                      width: double.infinity,
                      child: Text(
                        "Buat Password Baru",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        "Silahkan Masukkan password baru untuk akun ${c.email.value}",
                        style: const TextStyle(fontSize: 16, color: GRAY4),
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Password
                    TextField(
                      controller: c.passwordController,
                      onChanged: (value) => c.password.value = value,
                      obscureText: !c.showPassword.value,
                      decoration: formStyle(
                        label: "Password",
                        suffixIcon: IconButton(
                          onPressed: () {
                            c.showPassword(!c.showPassword.value);
                          },
                          icon: Icon(!c.showPassword.value
                              ? Icons.visibility_off
                              : Icons.visibility),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Konfirmasi Password
                    TextField(
                      controller: c.confirmPasswordController,
                      onChanged: (value) => c.confirmPassword.value = value,
                      obscureText: !c.showConfirmPassword.value,
                      decoration: formStyle(
                        label: "Konfirmasi Password",
                        suffixIcon: IconButton(
                          onPressed: () {
                            c.showConfirmPassword(!c.showConfirmPassword.value);
                          },
                          icon: Icon(!c.showConfirmPassword.value
                              ? Icons.visibility_off
                              : Icons.visibility),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.4,
                    ),
                    LoadButton(
                        onTap: c.password.value.length >= 6 &&
                                c.confirmPassword.value.length >= 6
                            ? c.submit
                            : null,
                        loading: false,
                        text: "KIRIM"),
                  ],
                ),
              ),
            ),
          ),
        )));
  }
}
