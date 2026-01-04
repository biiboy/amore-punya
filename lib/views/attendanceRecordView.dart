import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/controllers/attendanceRecordController.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class AttendanceRecordView extends GetView<AttendanceRecordController> {
  const AttendanceRecordView({super.key});

  @override
  Widget build(BuildContext context) {
    var c = controller; // Inisialisasi controller

    return Obx(() => LoadingOverlay(
        opacity: 0.5,
        color: GRAY2,
        isLoading: c.oLoading.value,
        progressIndicator: overlayLoading(text: "Silakan Tunggu.."),
        child: Scaffold(
          appBar: AppBar(
            surfaceTintColor: Colors.white,
            backgroundColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
            title: const Text(
              'Riwayat Absensi',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            elevation: 0,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0), // Padding di sekeliling body
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                    width: MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                      onPressed: () => controller.pickDateRange(context),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: const BorderSide(color: GRAY9, width: 1)),
                      ),
                      child: Text(
                          'Filter Tanggal: ${formatDate2(controller.start.value)} - ${formatDate2(controller.end.value)}'),
                    )),
                const SizedBox(height: 4),
                Container(
                    width: MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                      onPressed: c.openForgot,
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                            side: const BorderSide(color: GRAY9, width: 1)),
                      ), // Fungsi untuk "Lupa Check In/Out"
                      child: const Text(
                        'Lupa Check In/Out',
                        style: TextStyle(color: GRAY9),
                      ),
                    )),
                const SizedBox(height: 20), // Jarak antara tombol dan daftar
                Expanded(
                  child: Obx(() {
                    if (c.attendanceList.isEmpty && !c.oLoading.value) {
                      return const Center(
                          child: Text("Tidak ada catatan di sini"));
                    }

                    return SmartRefresher(
                        controller: controller.refreshController,
                        enablePullDown: true,
                        enablePullUp:
                            controller.currentPage.value < c.totalPage.value,
                        onRefresh: controller.onRefresh,
                        onLoading: controller.onLoading,
                        child: ListView.builder(
                          itemCount: c.attendanceList.length,
                          itemBuilder: (context, index) {
                            final item = c.attendanceList[index];
                            return AttendanceRecordCard(
                              date: item['date'] as int,
                              day: item['day'].toString(),
                              checkIn: item['checkIn'] != null
                                  ? formatTime(item['checkIn'].toString())
                                  : '--:--',
                              checkOut: item['checkOut'] != null
                                  ? formatTime(item['checkOut'].toString())
                                  : '--:--',
                              forgot: item['reason_forgot_clock_in'] != null ||
                                  item['reason_forgot_clock_out'] != null,
                              isLate: item['is_late'],
                              lateText: item['late'],
                            );
                          },
                        ));
                  }),
                ),
              ],
            ),
          ),
        )));
  }
}

class AttendanceRecordCard extends StatelessWidget {
  final int date;
  final String day;
  final String checkIn;
  final String? checkOut;
  final bool? forgot;
  final bool? isLate;
  final String lateText;

  const AttendanceRecordCard({
    super.key,
    required this.date,
    required this.day,
    required this.checkIn,
    required this.checkOut,
    required this.forgot,
    required this.isLate,
    required this.lateText,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: forgot! ? Colors.red[100] : Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 8), // Margin antar card
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [MAIN_COLOR, Color(0xFF4B0082)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(
                  12,
                ),
              ),
              child: Center(
                child: Column(children: [
                  Text(date.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      )),
                  Text(day,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      )),
                ]),
              ),
            ),
            const SizedBox(width: 16), // Jarak antara lingkaran dan teks
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Check In',
                            style: TextStyle(color: GRAY5),
                          ),
                          Text(
                            checkIn,
                            style: const TextStyle(fontSize: 18, color: GRAY9),
                          )
                        ],
                      ),
                      Container(
                        width: 1.0, // Adjust the width as needed
                        height: 50.0, // Adjust the height as needed
                        color: GRAY4, // Or any other color
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Check Out',
                            style: TextStyle(color: GRAY5),
                          ),
                          Text(
                            checkOut ?? '--:--:--',
                            style: const TextStyle(fontSize: 18, color: GRAY9),
                          )
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  isLate!
                      ? Text("Telat $lateText",
                          style: TextStyle(
                              fontStyle: FontStyle.italic, color: RED8))
                      : Container(),
                  const SizedBox(height: 8),
                ],
              ),
            ),
            const SizedBox(width: 16),
          ],
        ),
      ),
    );
  }
}
