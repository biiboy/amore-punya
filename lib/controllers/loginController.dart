import 'dart:developer';

import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/normal.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:package_info_plus/package_info_plus.dart';

class LoginController extends GetxController {
  // Define variables
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  var bloading = false.obs;
  var showPassword = true.obs;
  var allowButton = false.obs;
  var version = "".obs;

  late final NormalProvider apiProvider;

  LoginController({required this.apiProvider});

  @override
  void onInit() async {
    super.onInit();
    init();
  }

  init() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    version(packageInfo.version);
  }

  void changeText(String val) {
    if (!emailController.text.contains("@")) {
      allowButton.value = false;
      return;
    }

    allowButton.value =
        emailController.text.isNotEmpty && passwordController.text.isNotEmpty;
  }

  // Define methods
  void login() async {
    bloading(true);
    FocusScope.of(Get.context!).unfocus();
    Map body = {
      "email": emailController.text,
      "password": passwordController.text,
    };

    var response = await apiProvider.accessApi(path: '/login', body: body);
    bloading(false);
    if (response['success'] == true) {
      GetStorage().write("_token", response['token']);
      var oldemail = GetStorage().read("_email");

      if (oldemail != null) {
        if (oldemail != emailController.text) {
          GetStorage().remove("face_recognition");
        }
      }
      GetStorage().write("_email", emailController.text);
      Get.toNamed('/pin');
    } else {
      showToast(response['message'], title: "Login gagal");
    }

    bloading(false);
  }

  void forgotPassword() {
    Get.toNamed('/password/email');
  }
}
