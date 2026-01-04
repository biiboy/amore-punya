import 'dart:io';

import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:amore_hris_android/provider/normal.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:file_picker/file_picker.dart';

class EmailPasswordController extends GetxController {
  final picker = ImagePicker();

  // Variabel-variabel dari gambar
  var loadingMessage = "".obs;
  var email = ''.obs;
  final emailController = TextEditingController();

  // GlobalKey untuk validasi form
  final formKey = GlobalKey<FormState>();

  late final NormalProvider normalProvider;
  EmailPasswordController({required this.normalProvider});

  @override
  void onInit() {
    super.onInit();
    emailController.text = email.value;
  }

  @override
  void onClose() {
    emailController.dispose();

    super.onClose();
  }

  // Fungsi untuk submit form
  submit() async {
    FocusScope.of(Get.context!).unfocus();

    if (formKey.currentState!.validate()) {
      loadingMessage("Submitting data...");

      Map<String, dynamic> body = {
        "email": email.value,
      };

      var response =
          await normalProvider.accessApi(path: '/password/email', body: body);

      loadingMessage("");

      if (response["success"] == true) {
        Get.toNamed("/password/otp", arguments: email.value);
        showToast(response["message"], success: true, title: "Success");
        return;
      }

      showToast(response["message"] ?? response["error"].toString());
    }
  }
}
