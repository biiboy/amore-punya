import 'dart:io';

import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;

class LoanFormController extends GetxController {
  final picker = ImagePicker();

  // Variabel-variabel dari gambar
  var loadingMessage = "".obs;

  var termin = ''.obs;
  var description = ''.obs;
  var amount = ''.obs;
  var file = ''.obs;
  var userId = ''.obs;

  final terminController = TextEditingController();
  final descriptionController = TextEditingController();
  final amountController = TextEditingController();

  // GlobalKey untuk validasi form
  final formKey = GlobalKey<FormState>();

  late final ApiProvider apiProvider;
  LoanFormController({required this.apiProvider});

  void showConfirmDialog() async {
    var result =
        await showConfirm(message: 'Anda Yakin ingin mengajukan pinjaman?');

    if (result == 1) {
      submit();
    }
  }

  getUser() async {
    var response = await apiProvider.accessApi(path: '/user', method: "GET");

    if (response['success'] == true) {
      userId(response["employee"]["id"].toString());
    }

    loadingMessage.value = "";
  }

  @override
  void onInit() {
    super.onInit();
    terminController.text = termin.value;
    descriptionController.text = description.value;
    amountController.text = amount.value;
    loadingMessage.value = "Sedang Memuat..";
    getUser();
  }

  @override
  void onClose() {
    terminController.dispose();
    descriptionController.dispose();
    amountController.dispose();
    super.onClose();
  }

  // Fungsi untuk submit form
  submit() async {
    FocusScope.of(Get.context!).unfocus();

    if (formKey.currentState!.validate()) {
      loadingMessage("Submitting data...");

      DateTime now = DateTime.now();
      String formattedDate = DateFormat('yyyy-MM-dd').format(now);

      Map body = {
        "employee_id": userId.value,
        "request_date": formattedDate,
        "amount": amount.value,
        "monthly_term": termin.value,
        "description": description.value,
      };

      var response = await apiProvider.accessApi(path: '/loan', body: body);

      loadingMessage("");

      if (response["success"] == true) {
        Get.back(result: "success");
        showToast(response["message"], success: true, title: "Success");
        return;
      }

      showToast(response["message"]);
    }
  }

  void pickFile() async {
    try {
      XFile? pickedFile =
          await picker.pickImage(source: ImageSource.gallery, imageQuality: 60);

      if (pickedFile != null) {
        file.value = pickedFile.path;
      }
    } catch (e) {
      showToast("Tidak bisa mengakses galeri".tr, success: false);
    }
  }

  void cancel() {
    Get.back(); // Kembali ke halaman sebelumnya
  }
}
