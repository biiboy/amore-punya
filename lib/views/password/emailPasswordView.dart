import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/controllers/document/documentFormController.dart';
import 'package:amore_hris_android/controllers/password/emailPasswordController.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';

class EmailPasswordView extends GetView<EmailPasswordController> {
  const EmailPasswordView({super.key});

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
                        "Reset Password",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const SizedBox(
                      width: double.infinity,
                      child: Text(
                        "Pastikan email Anda aktif. Kode OTP untuk reset password akan dikirim ke email Anda.",
                        style: TextStyle(fontSize: 16, color: GRAY4),
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Email
                    TextFormField(
                      controller: c
                          .emailController, // Gunakan controller yang sudah dibuat
                      onChanged: (value) => c.email.value = value,
                      maxLines: 1,

                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: 'Email Akun',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                              16.0), // Tambahkan border radius di sini
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Masukkan Email';
                        }
                        return null;
                      },
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.4,
                    ),
                    LoadButton(
                        onTap: c.email.value != '' ? c.submit : null,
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
