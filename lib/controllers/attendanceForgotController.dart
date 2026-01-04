import 'dart:developer';

import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'package:time_picker_spinner/time_picker_spinner.dart';

class AttendanceForgotController extends GetxController {
  // Variabel-variabel dari gambar
  var loadingMessage = "".obs;
  var type = 'Check In'.obs; // Default ke "Check In"
  var date = ''.obs;
  var timeIn = ''.obs;
  var reason = ''.obs;

  final reasonController = TextEditingController();
  final dateController = TextEditingController();
  final timeInController = TextEditingController();

  // GlobalKey untuk validasi form
  final formKey = GlobalKey<FormState>();
  Rx<TimeOfDay?> selectedTime = Rx<TimeOfDay?>(null);

  late final ApiProvider apiProvider;
  AttendanceForgotController({required this.apiProvider});

  @override
  void onInit() {
    super.onInit();
    reasonController.text = reason.value;
    dateController.text = date.value;
    timeInController.text = timeIn.value;
  }

  @override
  void onClose() {
    reasonController.dispose();
    dateController.dispose();
    timeInController.dispose();
    super.onClose();
  }

  // Fungsi untuk submit form
  void submit() async {
    FocusScope.of(Get.context!).unfocus();
    if (formKey.currentState!.validate()) {
      loadingMessage("Submitting data...");
      var response = {};

      if (type.value == "Check In") {
        var body = {
          "tanggal": date.value,
          "start_time": timeIn.value,
          "reason": reason.value,
        };
        response =
            await apiProvider.accessApi(path: '/forgot-clock-in', body: body);
      } else {
        var body = {
          "tanggal": date.value,
          "end_time": timeIn.value,
          "reason": reason.value,
        };
        response =
            await apiProvider.accessApi(path: '/forgot-clock-out', body: body);
      }

      log(response.toString());

      loadingMessage("");

      if (response["success"] == true) {
        Get.back(result: "success");
        showToast(response["message"], success: true, title: "Success");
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
  Future<void> chooseTime() async {
    final result = await Get.dialog(
      AlertDialog(
        title: const Text('Pilih Waktu Masuk'),
        content: TimePickerSpinner(
          is24HourMode: true,
          normalTextStyle: const TextStyle(fontSize: 24, color: Colors.grey),
          highlightedTextStyle:
              const TextStyle(fontSize: 32, color: Colors.black),
          spacing: 50,
          itemHeight: 80,
          isForce2Digits: true,
          onTimeChange: (time) {
            selectedTime.value = TimeOfDay.fromDateTime(time);
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              if (selectedTime.value != null) {
                Get.back(result: selectedTime.value);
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
      timeIn.value = '$hourFormatted:$minuteFormatted';
      timeInController.text = timeIn.value;
    }
  }

  void cancel() {
    Get.back(); // Kembali ke halaman sebelumnya
  }
}
