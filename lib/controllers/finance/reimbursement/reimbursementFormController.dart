import 'dart:io';

import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;

class ReimbursementFormController extends GetxController {
  final picker = ImagePicker();

  // Variabel-variabel dari gambar
  var loadingMessage = "".obs;

  var name = ''.obs;
  var description = ''.obs;
  var amount = ''.obs;
  var file = ''.obs;
  var userId = ''.obs;

  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final amountController = TextEditingController();

  // GlobalKey untuk validasi form
  final formKey = GlobalKey<FormState>();

  late final ApiProvider apiProvider;
  ReimbursementFormController({required this.apiProvider});

  void showConfirmDialog() async {
    var result = await showConfirm(
        message: 'Anda Yakin ingin mengajukan reimbursement?');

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
    nameController.text = name.value;
    descriptionController.text = description.value;
    amountController.text = amount.value;
    loadingMessage.value = "Sedang Memuat..";
    getUser();
  }

  @override
  void onClose() {
    nameController.dispose();
    descriptionController.dispose();
    amountController.dispose();
    super.onClose();
  }

  // Fungsi untuk submit form
  submit() async {
    FocusScope.of(Get.context!).unfocus();
    if (file.value == "") {
      return showToast("Lampiran harus di isi");
    }
    if (formKey.currentState!.validate()) {
      loadingMessage("Submitting data...");

      DateTime now = DateTime.now();
      String formattedDate = DateFormat('yyyy-MM-dd').format(now);

      Map<String, dynamic> body = {
        "employee_id": userId.value,
        "request_date": formattedDate,
        "amount": amount.value,
        "title": name.value,
        "description": description.value,
      };

      List<MultipartFile> attachments = [];
      if (file.value != "") {
        final attachment = File(file.value);
        final attachmentName = p.basename(attachment.path);
        attachments.add(MultipartFile(attachment, filename: attachmentName));
      }

      final formData = FormData({
        "employee_id": userId.value,
        "request_date": formattedDate,
        "amount": amount.value,
        "title": name.value,
        "description": description.value,
        "attachments[]": attachments
      });

      var response = await apiProvider.accessMultipart(
          path: '/reimbursement', body: formData);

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
