import 'dart:ffi';
import 'dart:math' as math;

import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/controllers/attendanceCaptureController.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttendanceCaptureView extends GetView<AttendanceCaptureController> {
  const AttendanceCaptureView({super.key});

  @override
  Widget build(BuildContext context) {
    var c = controller;
    return Obx(() => Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: BACKGROUND,
            title: Text(!c.autoFace.value ? 'Foto Wajah' : 'Deteksi Wajah'),
          ),
          body: Stack(fit: StackFit.expand, children: [
            Container(
              alignment: Alignment.center,
              color: Colors.black,
              child: Obx(() {
                if (c.selectedCamera.value == null) {
                  return const Center(child: CircularProgressIndicator());
                }

                return CameraPreview(c.cameraController!);
              }),
            ),
            ColorFiltered(
              colorFilter: const ColorFilter.mode(
                BACKGROUND,
                BlendMode.srcOut,
              ),
              child: Stack(
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.black,
                      backgroundBlendMode: BlendMode.dstOut,
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Container(
                      height: 405,
                      margin: const EdgeInsets.symmetric(horizontal: 32),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(
                          12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
              alignment: Alignment.topCenter,
              padding: const EdgeInsets.only(top: 70, left: 32, right: 32),
              child: Text(
                !c.autoFace.value
                    ? "Arahkan wajah Anda pada kamera kemudian tekan tangkap untuk memulai absensi"
                    : "Arahkan wajah Anda pada kotak untuk memulai absensi",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: GRAY5),
              ),
            ),
            c.onMatch.value && c.autoFace.value
                ? Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    margin: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 32),
                    alignment: Alignment.bottomCenter,
                    padding:
                        const EdgeInsets.only(bottom: 100, left: 32, right: 32),
                    child: const Text(
                      "Mencocokkan wajah... ",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: GRAY5),
                    ),
                  )
                : Container(),
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              alignment: Alignment.center,
              child: Container(
                height: 405,
                margin: const EdgeInsets.symmetric(horizontal: 32),
                decoration: BoxDecoration(
                  border: Border.all(
                      color: c.autoFace.value
                          ? (c.isDetecting.value ? GREEN6 : RED5)
                          : GRAY9,
                      width: 8),
                  borderRadius: BorderRadius.circular(
                    12,
                  ),
                ),
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
              alignment: Alignment.bottomCenter,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: c.toggleFlash,
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(
                          16), // Menyesuaikan padding agar ikon terlihat baik
                      backgroundColor: BLUE4,
                    ),
                    child: Icon(
                      c.isFlashOn.value ? Icons.flash_on : Icons.flash_off,
                      size:
                          24, // Menyesuaikan ukuran ikon agar sesuai dengan tombol
                      color: Colors.white, // Warna ikon (opsional)
                    ),
                  ),
                  c.autoFace.value
                      ? Container(
                          height: 60,
                        )
                      : ElevatedButton(
                          onPressed: c.capture,
                          style: ElevatedButton.styleFrom(
                            shape: const CircleBorder(),
                            padding: const EdgeInsets.all(
                                16), // Menyesuaikan padding agar ikon terlihat baik
                            backgroundColor: GRAY9,
                          ),
                          child: c.onMatch.value
                              ? const SizedBox(
                                  width: 48,
                                  height: 48,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(
                                  Icons.camera,
                                  size:
                                      48, // Menyesuaikan ukuran ikon agar sesuai dengan tombol
                                  color: Colors.white, // Warna ikon (opsional)
                                ),
                        ),
                  ElevatedButton(
                    onPressed: c.switchCamera,
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(
                          16), // Menyesuaikan padding agar ikon terlihat baik
                      backgroundColor: BLUE4,
                    ),
                    child: const Icon(
                      Icons.switch_camera,
                      size:
                          24, // Menyesuaikan ukuran ikon agar sesuai dengan tombol
                      color: Colors.white, // Warna ikon (opsional)
                    ),
                  ),
                ],
              ),
            ),
          ]),
        ));
  }
}
