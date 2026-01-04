import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:path/path.dart' as p;

// Pastikan Anda telah menambahkan dependency ini

class TakeSelfieController extends GetxController {
  // Variabel untuk mengontrol kamera
  var cController = Rx<CameraController?>(null);
  set cameraController(value) => cController.value = value;
  get cameraController => cController.value;
  Rx<CameraDescription?> selectedCamera = Rx<CameraDescription?>(null);
  RxBool isFlashOn = false.obs;
  var loadingMessage = "".obs;

  // Inisialisasi kamera saat controller diinisialisasi
  late final ApiProvider apiProvider;
  TakeSelfieController({required this.apiProvider});

  @override
  void onInit() {
    super.onInit();
    _initializeCamera();
  }

  updateCamera() {
    cController.refresh();
  }

  Future<bool> requestCameraPermission() async {
    var status = await Permission.camera.status;
    if (!status.isGranted) {
      status = await Permission.camera.request();
    }
    return status.isGranted;
  }

  // Fungsi untuk inisialisasi kamera
  Future<void> _initializeCamera() async {
    await requestCameraPermission();
    final cameras = await availableCameras();
    if (cameras.isNotEmpty) {
      selectedCamera.value =
          cameras.last; // Pilih kamera belakang secara default
      _startCamera();
    }
  }

  // Fungsi untuk memulai kamera
  Future<void> _startCamera() async {
    if (selectedCamera.value != null) {
      cameraController = CameraController(
        selectedCamera.value!,
        ResolutionPreset.low,
        enableAudio: false,
      );

      try {
        await cameraController!.initialize();
        // cameraController.setCameraOrientation(DeviceOrientation.portraitUp);
        /*
        await cameraController!
            .lockCaptureOrientation(DeviceOrientation.landscapeRight);
            */
        updateCamera();
      } catch (e) {
        if (kDebugMode) {
          print('Error initializing camera: $e');
        }
      }
    }
  }

  void capture() async {
    loadingMessage.value = "Sedang Mengupload...";
    try {
      final image = await cameraController.takePicture();

      Map<String, dynamic> body = {};
      final attachment = File(image.path);
      final attachmentName = p.basename(attachment.path);
      body["image_compare"] =
          MultipartFile(attachment, filename: attachmentName);
      final formData = FormData(body);

      var response = await apiProvider.accessMultipart(
          path: '/user/image-compare', body: formData);
      if (response["success"] == true) {
        var selfie = File(image.path).readAsBytesSync();
        var base64Image = base64Encode(selfie);
        GetStorage().write("face_recognition", base64Image);
        if (Get.arguments == 1) {
          Get.back();
          showToast("mengganti wajah pembanding sukses",
              success: true, title: "Sukses");
        } else {
          Get.offAllNamed("/home");
        }
      } else {
        showToast(response["message"]);
      }
    } catch (e) {
      if (kDebugMode) {
        log(e.toString());
      }
    }
    loadingMessage.value = "";
  }

  // Fungsi untuk mengaktifkan/menonaktifkan flash
  void toggleFlash() {
    isFlashOn.value = !isFlashOn.value;
    cameraController
        ?.setFlashMode(isFlashOn.value ? FlashMode.torch : FlashMode.off);
  }

  // Fungsi untuk mengganti kamera (depan/belakang)
  void switchCamera() async {
    final cameras = await availableCameras();
    final currentCameraIndex = cameras.indexOf(selectedCamera.value!);
    final newCameraIndex = (currentCameraIndex + 1) % cameras.length;
    selectedCamera.value = cameras[newCameraIndex];
    _startCamera(); // Mulai ulang kamera dengan kamera yang baru dipilih
  }

  // Bersihkan controller saat tidak digunakan lagi
  @override
  void onClose() {
    cameraController?.dispose();
    super.onClose();
  }
}
