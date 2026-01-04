import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'package:image_picker/image_picker.dart';

class RescheduleFormController extends GetxController {
  final picker = ImagePicker();

  // Variabel-variabel dari gambar
  var loadingMessage = "".obs;
  var date = ''.obs;
  var karyawanID = ''.obs;
  var karyawanName = ''.obs;
  var karyawanBranch = ''.obs;
  var karyawanList = [].obs;

  var userId = "".obs;

  var originShift = "".obs;
  var replaceShift = "".obs;
  var originShiftId = "".obs;
  var replaceShiftId = "".obs;

  final dateController = TextEditingController();

  // GlobalKey untuk validasi form
  final formKey = GlobalKey<FormState>();

  late final ApiProvider apiProvider;
  RescheduleFormController({required this.apiProvider});

  void showConfirmDialog() async {
    var result =
        await showConfirm(message: 'Anda Yakin ingin memindahkan jadwal?');

    if (result == 1) {
      submit();
    }
  }

  @override
  void onInit() {
    super.onInit();
    dateController.text = date.value;
    init();
  }

  init() async {
    loadingMessage("Mohon tunggu...");
    await getUser();

    loadingMessage("");
  }

  @override
  void onClose() {
    dateController.dispose();
    super.onClose();
  }

  getUser() async {
    var response = await apiProvider.accessApi(path: '/user', method: "GET");

    if (response['success'] == true) {
      userId(response["employee"]["id"].toString());
    }
  }

  openEmployeeList() async {
    var result = await Get.toNamed('/employee/select', arguments: userId.value);
    if (result != null) {
      karyawanName.value = result['employee'];
      karyawanBranch.value = result['branch'];
      karyawanID.value = result['id'].toString();
      getShift();
    }
  }

  // Fungsi untuk submit form
  submit() async {
    FocusScope.of(Get.context!).unfocus();

    if (formKey.currentState!.validate()) {
      loadingMessage("Submitting data...");

      Map body = {
        "requester_id": userId.value,
        "approver_id": karyawanID.value,
        "switch_date": date.value,
        "original_shift_id": originShiftId.value,
        "requested_shift_id": replaceShiftId.value,
      };

      var response =
          await apiProvider.accessApi(path: '/reschedule', body: body);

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
      initialDate: DateTime.now().add(Duration(days: 1)).toUtc().toLocal(),
      firstDate: DateTime.now().add(Duration(days: 1)).toUtc().toLocal(),
      lastDate: DateTime(2101),
    );
    if (pickedDate != null) {
      date.value = DateFormat('yyyy-MM-dd', 'id').format(pickedDate);
      dateController.text = date.value;
      getShift();
    }
  }

  getShift() async {
    if (date.value != "" && karyawanID.value != "") {
      loadingMessage.value = "Memeriksa jadwal...";
      var responseOrigin = await apiProvider.accessApi(
          path: '/shift?employee_id=${userId.value}&date=${date.value}',
          method: 'GET');

      if (responseOrigin["success"] == true) {
        if (responseOrigin['data'] != null) {
          originShiftId.value = responseOrigin['data']['shift_id'] != null
              ? responseOrigin['data']['shift_id'].toString()
              : '';
          if (originShiftId.value != '') {
            originShift.value =
                '${formatTime(responseOrigin['data']['shift']['time_started'].toString())} - ${formatTime(responseOrigin['data']['shift']['time_ended'].toString())}';
          } else {
            originShift.value = '';
          }
        } else {
          originShiftId.value = '';
          originShift.value = '';
        }
      } else {
        originShiftId.value = '';
        originShift.value = '';
      }

      var responseReplace = await apiProvider.accessApi(
          path: '/shift?employee_id=${karyawanID.value}&date=${date.value}',
          method: 'GET');

      if (responseReplace["success"] == true) {
        if (responseReplace['data'] != null) {
          replaceShiftId.value = responseReplace['data']['shift_id'] != null
              ? responseReplace['data']['shift_id'].toString()
              : '';
          if (replaceShiftId.value != '') {
            replaceShift.value =
                '${formatTime(responseReplace['data']['shift']['time_started'].toString())} - ${formatTime(responseReplace['data']['shift']['time_ended'].toString())}';
          } else {
            replaceShift.value = '';
          }
        } else {
          replaceShiftId.value = '';
          replaceShift.value = '';
        }
      } else {
        replaceShiftId.value = '';
        replaceShift.value = '';
      }

      loadingMessage.value = "";
    }
  }

  void cancel() {
    Get.back(); // Kembali ke halaman sebelumnya
  }
}
