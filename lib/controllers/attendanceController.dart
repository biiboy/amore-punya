import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:path/path.dart' as p;
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AttendanceController extends GetxController {
  var loadingMessage = "".obs;
  var realTimeNow = ''.obs;
  var timeCheckin = '--:--'.obs;
  var timeCheckout = '--:--'.obs;
  var location = ''.obs;
  var distance = 0.0.obs;
  var lon = 0.0.obs;
  var lat = 0.0.obs;
  var oLon = 0.0.obs;
  var oLat = 0.0.obs;

  var employeeId = "".obs;

  var selectedMode = 'Auto Face Detection'.obs;
  Timer? _timer;

  late final ApiProvider apiProvider;
  AttendanceController({required this.apiProvider});

  @override
  void onInit() {
    super.onInit();
    oLon(-6.271282637617321);
    oLat(106.97543045860871);
    if (GetStorage().read("_absence_mode") != null) {
      selectedMode.value = GetStorage().read("_absence_mode");
    } else {
      GetStorage().write("_absence_mode", selectedMode.value);
    }
    init();
    _updateTime();
  }

  void init() async {
    loadingMessage.value = "Mohon tunggu..";
    try {
      var position = await currentPosition();
      lon.value = position.longitude;
      lat.value = position.latitude;
      var result = await geocodingCoordinate(
          position.latitude.toString(), position.longitude.toString());
      location.value = result;
    } catch (e) {
      Get.back();
      showToast(
          "Anda belum menghidupkan GPS, silahkan aktifkan GPS terlebih dahulu");
    }

    try {
      await getAttendance();

      distance.value =
          calculateDistance(lat.value, lon.value, oLon.value, oLat.value);
      loadingMessage.value = "";
    } catch (e) {
      Get.back();
      showToast("Mengambil data absensi gagal");
    }
  }

  changeMode(String value) async {
    selectedMode.value = value;
  }

  getAttendance() async {
    try {
      var response =
          await apiProvider.accessApi(path: '/attendance', method: "GET");

      if (response['success'] == true) {
        timeCheckin.value = response['data']['time_started'] != null
            ? response['data']['time_started'].toString().substring(0, 5)
            : "--:--";
        timeCheckout.value = response['data']['time_ended'] != null
            ? response['data']['time_ended'].toString().substring(0, 5)
            : "--:--";
      }
    } catch (e) {}
  }

  showAbsenceModeDialog() {
    Get.defaultDialog(
      title: 'Ubah Mode Absensi',
      content: Column(
        children: [
          Obx(() => RadioListTile<String>(
                title: const Text('Auto Face Detection'),
                value: 'Auto Face Detection',
                groupValue: selectedMode.value,
                onChanged: (value) => changeMode(value!),
              )),
          Obx(() => RadioListTile<String>(
                title: const Text('Photo Capture'),
                value: 'Photo Capture',
                groupValue: selectedMode.value,
                onChanged: (value) => changeMode(value!),
              )),
        ],
      ),
      confirm: SizedBox(
          height: 50,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              // Implementasi logika penyimpanan di sini
              GetStorage().write("_absence_mode", selectedMode.value);
              Get.back(); // Tutup dialog
              showToast('Mode absen berubah ke "${selectedMode.value}"',
                  success: true, title: "Success");
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: MAIN_COLOR,
            ),
            child: const Text(
              'Simpan',
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          )),
    );
  }

  openCapture() async {
    if (timeCheckout.value != "--:--") {
      return showToast("Kamu sudah absensi hari ini",
          success: true, title: "Maaf");
    }

    loadingMessage.value = "Mohon tunggu..";
    var position = await currentPosition();
    lon.value = position.longitude;
    lat.value = position.latitude;

    distance.value = calculateDistance(
        position.latitude, position.longitude, oLon.value, oLat.value);

    loadingMessage.value = "";
    if (distance.value < LIMIT_DIST) {
      return showToast("Kamu tidak berada di kantor", title: "Maaf");
    }

    var result = await Get.toNamed("/attendance/capture");

    if (result != null) {
      if (timeCheckin.value == "--:--") {
        uploadCheckIn(result);
      } else {
        uploadCheckOut(result);
      }
    }
  }

  uploadCheckIn(String image) async {
    loadingMessage.value = "Mengupload absensi...";
    if (GetStorage().read("face_recognition") != null) {
      var faceRecognizing = GetStorage().read("face_recognition");
      var byteFaceRecognizing = base64Decode(faceRecognizing);
      final file = File(image);
      final fileName = p.basename(file.path);
      final formData = FormData({
        "start_time": DateFormat('HH:mm')
            .format(DateTime.now().toUtc().toLocal())
            .toString(),
        "lat": lat.value.toString(),
        "lng": lon.value.toString(),
        'proof_image': MultipartFile(file, filename: fileName),
        'face_recognition':
            MultipartFile(byteFaceRecognizing, filename: fileName),
      });

      var response =
          await apiProvider.accessMultipart(path: '/clock-in', body: formData);

      if (response['success'] == true) {
        showToast(response['message'], success: true, title: "Success");
        init();
      } else {
        showToast(response['message'], success: false, title: "Error");
      }
    } else {
      showToast("Wajah Pembanding Tidak ditemukan");
    }

    loadingMessage.value = "";
  }

  uploadCheckOut(String image) async {
    loadingMessage.value = "Mengupload absensi...";
    if (GetStorage().read("face_recognition") != null) {
      var faceRecognizing = GetStorage().read("face_recognition");
      var byteFaceRecognizing = base64Decode(faceRecognizing);
      final file = File(image);
      final fileName = p.basename(file.path);

      final formData = FormData({
        "start_time":
            DateFormat('HH:mm:ss').format(DateTime.now().toUtc().toLocal()),
        "lat": lat.value,
        "lng": lon.value,
        'proof_image': MultipartFile(file, filename: fileName),
        'face_recognition':
            MultipartFile(byteFaceRecognizing, filename: fileName),
      });

      var response =
          await apiProvider.accessMultipart(path: '/clock-out', body: formData);

      if (response['success'] == true) {
        showToast(response['message'], success: true, title: "Success");
        init();
      } else {
        showToast(response['message'], success: false, title: "Error");
        loadingMessage.value = "";
      }
    } else {
      showToast("Wajah Pembanding Tidak ditemukan");
    }
  }

  uploadCheckPoint() async {
    loadingMessage.value = "Mengambil lokasi...";
    var position = await currentPosition();
    lon.value = position.longitude;
    lat.value = position.latitude;
    loadingMessage.value = "";

    var image = await Get.toNamed("/attendance/capture");
    if (image != null) {
      loadingMessage.value = "Mengupload cekpoin...";
      if (GetStorage().read("face_recognition") != null) {
        var faceRecognizing = GetStorage().read("face_recognition");
        var byteFaceRecognizing = base64Decode(faceRecognizing);
        final file = File(image);
        final fileName = p.basename(file.path);

        final formData = FormData({
          "end_time":
              DateFormat('HH:mm:ss').format(DateTime.now().toUtc().toLocal()),
          "lat": lat.value,
          "lng": lon.value,
          'proof_image': MultipartFile(file, filename: fileName),
          'face_recognition':
              MultipartFile(byteFaceRecognizing, filename: fileName),
        });

        var response = await apiProvider.accessMultipart(
            path: '/checkpoint', body: formData);

        if (response['success'] == true) {
          showToast(response['message'], success: true, title: "Success");
          init();
        } else {
          showToast(response["message"], success: false, title: "Error");
          loadingMessage.value = "";
        }
      } else {
        showToast("Wajah Pembanding Tidak ditemukan");
      }
    }
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.dispose();
  }

  void _updateTime() {
    realTimeNow(
        DateFormat('HH:mm:ss').format(DateTime.now().toUtc().toLocal()));
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      realTimeNow(
          DateFormat('HH:mm:ss').format(DateTime.now().toUtc().toLocal()));
    });
  }
}
