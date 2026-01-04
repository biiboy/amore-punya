import 'dart:developer';
import 'dart:ffi';
import 'dart:io';

import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;

class TimeOffFormController extends GetxController {
  final picker = ImagePicker();

  // Variabel-variabel dari gambar
  var loadingMessage = "".obs;
  var typeList = [].obs;
  var type = ''.obs;
  var dateStart = ''.obs;
  var dateEnd = ''.obs;
  var file = ''.obs;
  var note = ''.obs;

  var karyawanID = ''.obs;
  var karyawanName = ''.obs;
  var karyawanBranch = ''.obs;
  var karyawanList = [].obs;
  var userId = "".obs;

  final noteController = TextEditingController();
  final dateStartController = TextEditingController();
  final dateEndController = TextEditingController();

  // GlobalKey untuk validasi form
  final formKey = GlobalKey<FormState>();

  late final ApiProvider apiProvider;
  TimeOffFormController({required this.apiProvider});

  void showConfirmDialog() async {
    var result =
        await showConfirm(message: 'Anda Yakin ingin mengajukan cuti?');

    if (result == 1) {
      submit();
    }
  }

  @override
  void onInit() {
    super.onInit();
    noteController.text = note.value;
    dateStartController.text = dateStart.value;
    dateEndController.text = dateEnd.value;
    getType();
  }

  getUser() async {
    var response = await apiProvider.accessApi(path: '/user', method: "GET");

    if (response['success'] == true) {
      userId(response["employee"]["id"].toString());
    }
    loadingMessage.value = "";
  }

  @override
  void onClose() {
    noteController.dispose();
    dateStartController.dispose();
    dateEndController.dispose();
    super.onClose();
  }

  getType() async {
    loadingMessage("Mohon tunggu..");
    var response =
        await apiProvider.accessApi(path: '/leave/type', method: "GET");

    if (response['success'] == true) {
      var data = response["data"];
      data.insert(0, {"id": "", "name": "Pilih Tipe Cuti"});
      typeList.value = data;
    }
    getUser();
  }

  openEmployeeList() async {
    var result = await Get.toNamed('/employee/select', arguments: userId.value);
    if (result != null) {
      karyawanName.value = result['employee'];
      karyawanBranch.value = result['branch'];
      karyawanID.value = result['id'].toString();
    }
  }

  // Fungsi untuk submit form
  submit() async {
    FocusScope.of(Get.context!).unfocus();

    if (formKey.currentState!.validate()) {
      loadingMessage("Submitting data...");

      Map<String, dynamic> body = {
        "tipe_cuti": type.value,
        "start_date": dateStart.value,
        "end_date": dateEnd.value,
        'replacement_employee_id': karyawanID.value,
        "message": note.value,
      };

      print(body);
      print("lll");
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
          await apiProvider.accessMultipart(path: '/leave', body: formData);

      loadingMessage("");

      if (response["success"] == true) {
        Get.back(result: "success");
        showToast(response["message"], success: true, title: "Success");
        return;
      }

      showToast(response["message"]);
    }
  }

  void chooseDateStart() async {
    var name = 0;

    if (type.value != "") {
      try {
        for (var el in typeList) {
          if (el['id'].toString() == type.value) {
            name = el['days_before_allowed'];
          }
        }
      } catch (e) {}
    }

    DateTime? pickedDate = await showDatePicker(
      context: Get.context!,
      initialDate: DateTime.now()
          .add(Duration(days: name > 0 ? name : 0))
          .toUtc()
          .toLocal(),
      firstDate: name < 0
          ? DateTime.now().subtract(Duration(days: name * -1)).toUtc().toLocal()
          : DateTime.now().add(Duration(days: name)).toUtc().toLocal(),
      lastDate: DateTime(DateTime.now().year + 1, 12, 31),
    );
    if (pickedDate != null) {
      dateStart.value = DateFormat('yyyy-MM-dd', 'id').format(pickedDate);
      dateStartController.text = dateStart.value;
    }
  }

  void chooseDateEnd() async {
    var name = 0;
    if (type.value != "") {
      try {
        for (var el in typeList) {
          if (el['id'].toString() == type.value) {
            name = el['days_before_allowed'];
          }
        }
      } catch (e) {}
    }

    DateTime? pickedDate = await showDatePicker(
      context: Get.context!,
      initialDate: DateTime.now()
          .add(Duration(days: name > 0 ? name : 0))
          .toUtc()
          .toLocal(),
      firstDate: name < 0
          ? DateTime.now().subtract(Duration(days: name * -1)).toUtc().toLocal()
          : DateTime.now().add(Duration(days: name)).toUtc().toLocal(),
      lastDate: DateTime(DateTime.now().year + 1, 12, 31),
    );
    if (pickedDate != null) {
      dateEnd.value = DateFormat('yyyy-MM-dd', 'id').format(pickedDate);
      dateEndController.text = dateEnd.value;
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
