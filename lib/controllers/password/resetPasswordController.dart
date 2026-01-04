import 'dart:io';

import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:amore_hris_android/provider/normal.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:file_picker/file_picker.dart';

class ResetPasswordController extends GetxController {
  final picker = ImagePicker();

  // Variabel-variabel dari gambar
  var loadingMessage = "".obs;
  var email = "".obs;
  var otp = "".obs;
  var password = "".obs;
  var confirmPassword = "".obs;
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  var showPassword = false.obs;
  var showConfirmPassword = false.obs;

  // GlobalKey untuk validasi form
  final formKey = GlobalKey<FormState>();

  late final NormalProvider normalProvider;
  ResetPasswordController({required this.normalProvider});

  @override
  void onInit() {
    super.onInit();
    passwordController.text = password.value;
    confirmPasswordController.text = confirmPassword.value;

    Map arg = Get.arguments as Map;
    email.value = arg['email'];
    otp.value = arg['otp'];
  }

  @override
  void onClose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  // Fungsi untuk submit form
  submit() async {
    FocusScope.of(Get.context!).unfocus();

    if (formKey.currentState!.validate()) {
      if (passwordController.text == confirmPasswordController.text) {
        loadingMessage("Submitting data...");

        Map<String, dynamic> body = {
          "email": email.value,
          "otp": otp.value,
          "password": password.value
        };

        var response =
            await normalProvider.accessApi(path: '/password/reset', body: body);

        loadingMessage("");

        if (response["success"] == true) {
          Get.back(closeOverlays: true);
          Get.back(closeOverlays: true);
          Get.back(closeOverlays: true);
          showToast(response["message"], success: true, title: "Success");
          return;
        }

        showToast(response["message"]);
      } else {
        showToast("Password dan Konfirmasi Password tidak sama",
            success: false, title: "Error");
      }
    }
  }
}
