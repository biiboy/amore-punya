import 'dart:io';

import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:file_picker/file_picker.dart';

class EducationFormController extends GetxController {
  final picker = ImagePicker();

  // Variabel-variabel dari gambar
  var loadingMessage = "".obs;

  var institute = ''.obs;
  var major = ''.obs;
  var degree = ''.obs;
  var year = ''.obs;
  var file = ''.obs;

  final instituteController = TextEditingController();
  final degreeController = TextEditingController();
  final yearController = TextEditingController();
  final majorController = TextEditingController();

  // GlobalKey untuk validasi form
  final formKey = GlobalKey<FormState>();

  late final ApiProvider apiProvider;
  EducationFormController({required this.apiProvider});

  void showConfirmDialog() async {
    var result =
        await showConfirm(message: 'Anda Yakin ingin menambahkan pendidikan?');

    if (result == 1) {
      submit();
    }
  }

  @override
  void onInit() {
    super.onInit();
    instituteController.text = institute.value;
    degreeController.text = degree.value;
    majorController.text = major.value;
    yearController.text = year.value;
  }

  @override
  void onClose() {
    instituteController.dispose();
    degreeController.dispose();
    majorController.dispose();
    yearController.dispose();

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

      Map<String, dynamic> body = {
        "institute": institute.value,
        "degree": degree.value,
        "major": major.value,
        "year": year.value,
      };

      if (file.value != "") {
        final attachment = File(file.value);
        final fileSizeInBytes = await attachment.length();
        const maxSizeInBytes = LIMIT_FILE_SIZE * 1024 * 1024; // 1 MB

        if (fileSizeInBytes > maxSizeInBytes) {
          loadingMessage(""); // tutup loading jika gagal
          return showToast("Ukuran file maksimal $LIMIT_FILE_SIZE MB");
        }

        final attachmentName = p.basename(attachment.path);
        body["attachment"] =
            MultipartFile(attachment, filename: attachmentName);
      }

      final formData = FormData(body);

      var response =
          await apiProvider.accessMultipart(path: '/education', body: formData);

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
      FilePickerResult? result = await FilePicker.platform.pickFiles();

      if (result != null) {
        File pickedFile = File(result.files.single.path!);
        file.value = pickedFile.path;
      }
    } catch (e) {
      showToast("Tidak bisa mengakses file manager".tr, success: false);
    }
  }

  void cancel() {
    Get.back(); // Kembali ke halaman sebelumnya
  }
}
