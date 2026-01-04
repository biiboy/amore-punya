import 'dart:io';

import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:time_picker_spinner/time_picker_spinner.dart';

class OvertimeFormController extends GetxController {
  final picker = ImagePicker();

  // Variabel-variabel dari gambar
  var loadingMessage = "".obs;
  var date = ''.obs;
  var timeStart = ''.obs;
  var timeEnd = ''.obs;
  var image = ''.obs;
  var note = ''.obs;
  var userId = "".obs;

  final noteController = TextEditingController();
  final dateController = TextEditingController();
  final timeStartController = TextEditingController();
  final timeEndController = TextEditingController();

  // GlobalKey untuk validasi form
  final formKey = GlobalKey<FormState>();

  Rx<TimeOfDay?> selectedTimeStart = Rx<TimeOfDay?>(null);
  Rx<TimeOfDay?> selectedTimeEnd = Rx<TimeOfDay?>(null);

  late final ApiProvider apiProvider;
  OvertimeFormController({required this.apiProvider});

  void showConfirmDialog() async {
    var result =
        await showConfirm(message: 'Anda Yakin ingin mengajukan lembur?');

    if (result == 1) {
      submit();
    }
  }

  @override
  void onInit() {
    super.onInit();
    noteController.text = note.value;
    dateController.text = date.value;
    timeStartController.text = timeStart.value;
    timeEndController.text = timeEnd.value;
    loadingMessage.value = "Mohon tunggu..";
    getUser();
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
    dateController.dispose();
    timeStartController.dispose();
    timeEndController.dispose();
    super.onClose();
  }

  // Fungsi untuk submit form
  submit() async {
    FocusScope.of(Get.context!).unfocus();

    if (formKey.currentState!.validate()) {
      loadingMessage("Submitting data...");

      Map<String, dynamic> body = {
        "overtime_date": date.value,
        "start_time": timeStart.value,
        "end_time": timeEnd.value,
        "overtime_type_id": 1,
        //   "employee_id": userId.value,
        "message": note.value,
      };

      print(body);
      if (image.value != "") {
        final img = File(image.value);

        // Cek ukuran file maksimal 1 MB
        final fileSizeInBytes = await img.length();
        const maxSizeInBytes = LIMIT_FILE_SIZE * 1024 * 1024;

        if (fileSizeInBytes > maxSizeInBytes) {
          return showToast("Ukuran file maksimal $LIMIT_FILE_SIZE MB");
        }

        final imgName = p.basename(img.path);
        body["attachment"] = MultipartFile(img, filename: imgName);
      }

      final formData = FormData(body);

      var response =
          await apiProvider.accessMultipart(path: '/overtime', body: formData);

      loadingMessage("");

      if (response["success"] == true) {
        Get.back(result: "success");
        showToast("pengajuan lembur berhasil disimpan",
            success: true, title: "Success");
        return;
      }

      showToast(response["message"]);
    }
  }

  void chooseDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: Get.context!,
      initialDate: DateTime.now().toUtc().toLocal(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2101),
    );
    if (pickedDate != null) {
      date.value = DateFormat('yyyy-MM-dd', 'id').format(pickedDate);
      dateController.text = date.value;
    }
  }

  // Untuk menampilkan TimePicker
  Future<void> chooseTimeStart() async {
    final result = await Get.dialog(
      AlertDialog(
        title: const Text('Pilih Jam Mulai'),
        content: TimePickerSpinner(
          is24HourMode: true,
          normalTextStyle: const TextStyle(fontSize: 24, color: Colors.grey),
          highlightedTextStyle:
              const TextStyle(fontSize: 32, color: Colors.black),
          spacing: 50,
          itemHeight: 80,
          isForce2Digits: true,
          onTimeChange: (time) {
            selectedTimeStart.value = TimeOfDay.fromDateTime(time);
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              if (selectedTimeStart.value != null) {
                Get.back(result: selectedTimeStart.value);
              }
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );

    if (result != null && result is TimeOfDay) {
      final hourFormatted = result.hour.toString().padLeft(2, '0');
      final minuteFormatted = result.minute.toString().padLeft(2, '0');
      timeStart.value = '$hourFormatted:$minuteFormatted';
      timeStartController.text = timeStart.value;
    }
  }

  Future<void> chooseTimeEnd() async {
    final result = await Get.dialog(
      AlertDialog(
        title: const Text('Pilih Jam Berakhir'),
        content: TimePickerSpinner(
          is24HourMode: true,
          normalTextStyle: const TextStyle(fontSize: 24, color: Colors.grey),
          highlightedTextStyle:
              const TextStyle(fontSize: 32, color: Colors.black),
          spacing: 50,
          itemHeight: 80,
          isForce2Digits: true,
          onTimeChange: (time) {
            selectedTimeEnd.value = TimeOfDay.fromDateTime(time);
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              if (selectedTimeEnd.value != null) {
                Get.back(result: selectedTimeEnd.value);
              }
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );

    if (result != null && result is TimeOfDay) {
      final hourFormatted = result.hour.toString().padLeft(2, '0');
      final minuteFormatted = result.minute.toString().padLeft(2, '0');
      timeEnd.value = '$hourFormatted:$minuteFormatted';
      timeEndController.text = timeEnd.value;
    }
  }

  void pickFile() async {
    try {
      XFile? pickedFile =
          await picker.pickImage(source: ImageSource.gallery, imageQuality: 60);

      if (pickedFile != null) {
        image.value = pickedFile.path;
      }
    } catch (e) {
      showToast("Tidak bisa mengakses galeri".tr, success: false);
    }
  }

  void cancel() {
    Get.back(); // Kembali ke halaman sebelumnya
  }
}
