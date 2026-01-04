import 'package:amore_hris_android/components/passwordInputDialog.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class PinController extends GetxController {
  final pinController = TextEditingController();
  var oLoading = true.obs;
  var isLoading = false.obs;
  var isError = false.obs;
  var hasSet = true.obs;
  var displayMessage = "".obs;
  var nPin = "".obs;
  var email = "".obs;
  var imageCompare = "".obs;
  final args = Get.arguments;

  late final ApiProvider apiProvider;
  PinController({required this.apiProvider});

  @override
  void onInit() async {
    super.onInit();
    init();
  }

  init() async {
    if (args == null) {
      await checkPin();
      await getUser();
      oLoading.value = false;
    } else {
      hasSet.value = false;
      isLoading.value = false;
    }

    if (displayMessage.value == "") {
      Get.offAllNamed('/login');
    }
  }

  void showPasswordDialog() async {
    var result = await Get.dialog(const PasswordInputDialog());

    if (result != null) {
      checkPassword(result);
    }
  }

  void checkPassword(String password) async {
    oLoading(true);
    FocusScope.of(Get.context!).unfocus();
    Map body = {
      "email": email.value,
      "password": password,
    };

    var response = await apiProvider.accessApi(path: '/login', body: body);
    oLoading(false);
    if (response['success'] == true) {
      hasSet.value = false;
      showToast("Silahkan Masukkan Pin Baru Anda",
          title: "Login Sukses", success: true);
      displayMessage("Masukkan Pin Baru");
    } else {
      showToast("Password Salah", title: "Reset gagal");
    }
  }

  getUser() async {
    var response = await apiProvider.accessApi(path: '/user', method: "GET");

    if (response['success'] == true) {
      email(response["email"]);
      imageCompare(response["image_compare_url"]);
    } else {
      Get.offAllNamed('/login');
    }
  }

  checkPin() async {
    var response =
        await apiProvider.accessApi(path: '/pin/check', method: "GET");

    if (response['message'] != "Gagal terhubung ke server") {
      if (response['success'] == true) {
        displayMessage("Masukkan Pin Anda");
      } else {
        hasSet.value = false;
        displayMessage("Masukkan Pin Baru");
      }
    }
  }

  void newPin(String pin) async {
    isLoading(true);
    FocusScope.of(Get.context!).unfocus();
    Map body = {
      "pin_code": pin,
    };

    var response = await apiProvider.accessApi(path: '/pin/update', body: body);

    if (response['success'] == true) {
      showToast("pin baru berhasil dibuat", success: true, title: "Success");
      await Future.delayed(const Duration(seconds: 1));
      validatePin(pin);
    } else {
      showToast(response['message']);
    }

    isLoading(false);
  }

  void validatePin(String pin) async {
    isLoading(true);
    FocusScope.of(Get.context!).unfocus();
    Map body = {
      "pin_code": pin,
    };

    var response =
        await apiProvider.accessApi(path: '/pin/validate', body: body);
    if (response['success'] == true) {
      var box = GetStorage();
      if (box.read("face_recognition") == null) {
        if (imageCompare.value != "") {
          var faceRecognition =
              await convertImageUrlToBase64(imageCompare.value);

          if (faceRecognition != "") {
            box.write("face_recognition", faceRecognition);
            Get.offAllNamed("/home");
          } else {
            Get.offAllNamed("/take-selfie");
          }
        } else {
          Get.offAllNamed("/take-selfie");
        }
      } else {
        Get.offAllNamed("/home");
      }
    } else {
      pinController.clear();
      isError(true);
    }

    isLoading(false);
  }
}
