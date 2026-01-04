import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:ui';
import 'dart:ui';
// ignore: depend_on_referenced_packages
import 'package:flutter/services.dart';
import 'package:image/image.dart' as imglib;

import 'package:amore_hris_android/configs/helper.dart';
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter_face_api/flutter_face_api.dart' as regula;
import 'package:permission_handler/permission_handler.dart';
// Pastikan Anda telah menambahkan dependency ini

class AttendanceCaptureController extends GetxController {
  // Variabel untuk mengontrol kamera
  var cController = Rx<CameraController?>(null);
  set cameraController(value) => cController.value = value;
  get cameraController => cController.value;
  Rx<CameraDescription?> selectedCamera = Rx<CameraDescription?>(null);
  RxBool isFlashOn = false.obs;

  var faceSdk = regula.FaceSDK.instance;

  var isDetecting = false.obs;
  var onFace = false.obs;
  var onMatch = false.obs;
  var autoFace = true.obs;
  var isFrontCamera = true.obs;

  // Inisialisasi kamera saat controller diinisialisasi
  @override
  void onInit() {
    super.onInit();
    if (GetStorage().read("_absence_mode") != null) {
      autoFace.value =
          GetStorage().read("_absence_mode") == "Photo Capture" ? false : true;
    }

    _initializeCamera();
  }

  Future<bool> requestCameraPermission() async {
    var status = await Permission.camera.status;
    if (!status.isGranted) {
      status = await Permission.camera.request();
    }
    return status.isGranted;
  }

  updateCamera() {
    cController.refresh();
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

        await cameraController!
            .lockCaptureOrientation(DeviceOrientation.portraitUp);

        isFrontCamera.value =
            selectedCamera.value!.lensDirection == CameraLensDirection.front;

        updateCamera();
        cameraController!.startImageStream(_processCameraImage);
      } catch (e) {
        if (kDebugMode) {
          print('Error initializing camera: $e');
        }
      }
    }
  }

  Future<void> _processCameraImage(CameraImage image) async {
    if (!autoFace.value) return;
    if (onFace.value) return;
    onFace.value = true;
    isDetecting.value = false;

    try {
      final imglib.Image? img = await compute(_convertYUV420toImage, image);
      if (img == null) {
        log("Failed to convert image");
        return;
      }

      final Uint8List bytes = imglib.encodeJpg(img, quality: 80);

      final faceImage =
          regula.DetectFacesRequest(bytes, regula.DetectFacesConfig());

      var response = await faceSdk.detectFaces(faceImage);
      if (kDebugMode) {
        print("${response.allDetections!.length} wajah terdeteksi");
      }
      if (response.allDetections!.isNotEmpty) {
        isDetecting.value = true;
        await capture();
      }
    } catch (e) {
      log("Error in _processCameraImage: $e");
    } finally {
      onFace.value = false;
    }
  }

  static imglib.Image? _convertYUV420toImage(CameraImage image) {
    try {
      final int width = image.width;
      final int height = image.height;
      final int uvRowStride = image.planes[1].bytesPerRow;
      final int uvPixelStride = image.planes[1].bytesPerPixel!;

      var img = imglib.Image(
          width: width, height: height); // Perhatikan urutan parameter

      for (int x = 0; x < width; x++) {
        for (int y = 0; y < height; y++) {
          final int uvIndex =
              uvPixelStride * (x / 2).floor() + uvRowStride * (y / 2).floor();
          final int index = y * width + x;

          final yp = image.planes[0].bytes[index];
          final up = image.planes[1].bytes[uvIndex];
          final vp = image.planes[2].bytes[uvIndex];

          int r = (yp + vp * 1436 / 1024 - 179).round().clamp(0, 255);
          int g = (yp - up * 46549 / 131072 + 44 - vp * 93604 / 131072 + 91)
              .round()
              .clamp(0, 255);
          int b = (yp + up * 1814 / 1024 - 227).round().clamp(0, 255);

          img.setPixelRgba(x, y, r, g, b, 1);
        }
      }

      return img;
    } catch (e) {
      print("Error in _convertYUV420toImage: $e");
      return null;
    }
  }

  void manualCapture() async {
    final image = await cameraController.takePicture();
    Get.back(result: image.path);
  }

  capture() async {
    try {
      if (onMatch.value) return;
      onMatch(true);
      if (GetStorage().read("face_recognition") == null) {
        onMatch(false);
        showToast("Kamu belum menset wajah pembanding");
        Get.back();
        return;
      }

      final image = await cameraController.takePicture();
      regula.MatchFacesImage mfImage1 = regula.MatchFacesImage(
          File(image.path).readAsBytesSync(), regula.ImageType.PRINTED);

      Uint8List bytes = base64Decode(GetStorage().read("face_recognition"));
      regula.MatchFacesImage mfImage2 =
          regula.MatchFacesImage(bytes, regula.ImageType.PRINTED);

      var request = regula.MatchFacesRequest([mfImage1, mfImage2]);
      var response = await faceSdk.matchFaces(request);
      var split = await faceSdk.splitComparedFaces(response.results, 0.75);
      var match = split.matchedFaces;
      var sim = 0.0;
      if (match.isNotEmpty) {
        sim = match[0].similarity * 100;
      }
      if (kDebugMode) {
        log("Kecocokan $sim%");
      }
      if (sim >= 90) {
        Get.back(result: image.path);
      } else {
        Get.back();
        showToast("Itu bukan kamu", title: "Deteksi Wajah");
      }
    } catch (e) {
      if (kDebugMode) {
        log(e.toString());
      }
    }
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
