import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/controllers/attendanceController.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';

class AttendanceView extends GetView<AttendanceController> {
  const AttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    var c = controller;
    return Obx(() => LoadingOverlay(
        opacity: 0.5,
        color: GRAY6,
        isLoading: c.loadingMessage.value != "",
        progressIndicator: overlayLoading(text: c.loadingMessage.value),
        child: Scaffold(
          appBar: AppBar(
            surfaceTintColor: Colors.white,
            backgroundColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
            title: const Text(
              'Absensi',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            elevation: 0,
            actions: [
              InkWell(
                onTap: c.showAbsenceModeDialog,
                child: const Icon(
                  Icons.settings_applications,
                  size: 24,
                ),
              ),
              const SizedBox(
                width: 16,
              )
            ],
          ),
          body: SingleChildScrollView(
              child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    c.realTimeNow.value,
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Center(
                  child: Text(
                    "Waktu Lokal Indonesia",
                    style: TextStyle(fontSize: 16, color: GRAY5),
                  ),
                ),
                const SizedBox(height: 32),
                Center(
                  child: GestureDetector(
                    onTap: c.loadingMessage.value == '' ? c.openCapture : null,
                    child: Container(
                      padding: const EdgeInsets.all(40),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: c.loadingMessage.value == ''
                              ? [MAIN_COLOR, Color(0xFF4B0082)]
                              : [GRAY6, GRAY3],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(120),
                      ),
                      child: c.loadingMessage.value != ""
                          ? const SizedBox(
                              height: 70,
                              width: 70,
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                    c.timeCheckout.value != "--:--"
                                        ? Icons.check
                                        : Icons.exit_to_app,
                                    size: 50,
                                    color: Colors.white),
                                const SizedBox(height: 8),
                                Text(
                                  c.timeCheckin.value != "--:--" &&
                                          c.timeCheckout.value != "--:--"
                                      ? 'HADIR'
                                      : c.timeCheckin.value != "--:--"
                                          ? 'CHECK OUT'
                                          : 'CHECK IN',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                Container(
                    margin: const EdgeInsets.symmetric(horizontal: 32),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              child: const Icon(
                                Icons.access_time,
                                size: 40,
                                color: RED6,
                              ),
                            ),
                            const Text(
                              'Absen Datang',
                              style: TextStyle(fontSize: 12, color: GRAY5),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              c.timeCheckin.value,
                              style: const TextStyle(
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              child: const Icon(
                                Icons.logout,
                                size: 40,
                                color: RED6,
                              ),
                            ),
                            const Text(
                              'Absen Pulang',
                              style: TextStyle(fontSize: 12, color: GRAY5),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              c.timeCheckout.value,
                              style: const TextStyle(fontSize: 18),
                            ),
                          ],
                        ),
                      ],
                    )),
                const SizedBox(height: 40),
                Card(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Lokasi Anda',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          c.location.value,
                          style: const TextStyle(
                            fontSize: 16,
                            color: GRAY4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                SizedBox(
                    height: 50,
                    width: MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                        onPressed: c.uploadCheckPoint,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: MAIN_COLOR,
                        ),
                        child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.pin_drop,
                                color: Colors.white,
                              ),
                              SizedBox(
                                width: 12,
                              ),
                              Text(
                                'Tambah Cekpoin',
                                style: TextStyle(
                                    fontSize: 16, color: Colors.white),
                              ),
                            ]))),
                const SizedBox(
                  height: 16,
                ),
              ],
            ),
          )),
        )));
  }
}
