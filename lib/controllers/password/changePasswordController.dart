import 'dart:io';

import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:amore_hris_android/provider/normal.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:file_picker/file_picker.dart';

class ChangePasswordController extends GetxController {
  final picker = ImagePicker();

  // Variabel-variabel dari gambar
  var loadingMessage = "".obs;
  var email = "".obs;
  var oldPassword = "".obs;
  var newPassword = "".obs;
  var confirmPassword = "".obs;

  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  var showNewPassword = false.obs;
  var showOldPassword = false.obs;
  var showConfirmPassword = false.obs;

  // GlobalKey untuk validasi form
  final formKey = GlobalKey<FormState>();

  late final ApiProvider apiProvider;
  ChangePasswordController({required this.apiProvider});

  @override
  void onInit() {
    super.onInit();
    oldPasswordController.text = oldPassword.value;
    newPasswordController.text = newPassword.value;
    confirmPasswordController.text = confirmPassword.value;
    email.value = GetStorage().read("_email") ?? "";
  }

  @override
  void onClose() {
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  // Fungsi untuk submit form
  submit() async {
    FocusScope.of(Get.context!).unfocus();

    if (formKey.currentState!.validate()) {
      if (newPasswordController.text == confirmPasswordController.text) {
        loadingMessage("Submitting data...");

        Map<String, dynamic> body = {
          "email": email.value,
          "new_password": newPassword.value,
          "old_password": oldPassword.value
        };

        var response =
            await apiProvider.accessApi(path: '/password/change', body: body);

        loadingMessage("");

        if (response["success"] == true) {
          Get.back(closeOverlays: true);

          showToast(response["message"], success: true, title: "Success");
          return;
        }

        showToast(response["message"]);
      } else {
        showToast("Password Baru dan Konfirmasi Password tidak sama",
            success: false, title: "Error");
      }
    }
  }
}
