import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';

import 'package:amore_hris_android/controllers/takeSelfieController.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';

class TakeSelfieView extends GetView<TakeSelfieController> {
  const TakeSelfieView({super.key});

  @override
  Widget build(BuildContext context) {
    var c = controller;
    return Obx(() => LoadingOverlay(
        opacity: 0.5,
        color: GRAY6,
        isLoading: c.loadingMessage.value != "",
        progressIndicator: overlayLoading(text: c.loadingMessage.value),
        child: Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            centerTitle: true,
            backgroundColor: BACKGROUND,
            title: const Text('Ambil Foto Selfie'),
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

                // Tombol-tombol kontrol
              }),
            ),
            ColorFiltered(
              colorFilter: const ColorFilter.mode(
                BACKGROUND,
                BlendMode.srcOut,
              ), // This one will create the magic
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
              child: const Text(
                "Arahkan Wajah anda pada kotak dan capture foto untuk perbandingan absensi wajah ",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: GRAY5),
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              alignment: Alignment.center,
              child: Container(
                height: 405,
                margin: const EdgeInsets.symmetric(horizontal: 32),
                decoration: BoxDecoration(
                  border: Border.all(color: GRAY9),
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
                  ElevatedButton(
                    onPressed: c.capture,
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(
                          24), // Menyesuaikan padding agar ikon terlihat baik
                      backgroundColor: GRAY9,
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      size:
                          24, // Menyesuaikan ukuran ikon agar sesuai dengan tombol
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
        )));
  }
}
