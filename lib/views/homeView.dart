import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/controllers/homeController.dart';
import 'package:amore_hris_android/provider/api.provider.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_phosphor_icons/flutter_phosphor_icons.dart';

import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';

class HomeView extends GetView {
  const HomeView({super.key});

  HomeController initController() {
    Get.lazyPut(() => ApiProvider());
    return Get.put(HomeController(apiProvider: Get.find()));
  }

  @override
  Widget build(BuildContext context) {
    var c = initController();

    Future<void> refreshData() async {
      await Future(() => c.init());
    }

    return Obx(() => LoadingOverlay(
        opacity: 0.5,
        color: GRAY2,
        isLoading: c.oLoading.value,
        progressIndicator: overlayLoading(text: "Silakan Tunggu.."),
        child: Scaffold(
            extendBodyBehindAppBar: true,
            backgroundColor: GRAY0,
            appBar: AppBar(
              automaticallyImplyLeading: false,
              systemOverlayStyle: SystemUiOverlayStyle.light,
              backgroundColor: Colors.transparent,
              elevation: 0,
              surfaceTintColor: Colors.transparent,
            ),
            body: RefreshIndicator(
                onRefresh: refreshData,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 220,
                        decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                MAIN_COLOR,
                                Color.fromARGB(255, 136, 0, 23),
                              ],
                            ),
                            borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(25),
                                bottomRight: Radius.circular(25))),
                        child: Stack(children: [
                          Container(
                            alignment: Alignment.bottomRight,
                            child: Container(
                              width: 170,
                              height: 190,
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage('images/hris_home.png'),
                                  alignment: Alignment.topLeft,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          Container(
                              margin: const EdgeInsets.only(top: 32, left: 16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(
                                    height: 16,
                                  ),
                                  SizedBox(
                                      width: 200,
                                      child: Text(
                                        'Halo,\n${c.name}',
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 24),
                                      )),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Text(
                                    '${c.dateTimeNow}',
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 12),
                                  ),
                                ],
                              ))
                        ]),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Container(
                        padding: const EdgeInsets.all(18),
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 28, 62, 92),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                /* Text(
                                  '${c.day.value.toString().toUpperCase()} \n${c.date.value}',
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold),
                                ),*/
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Absen Datang',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(
                                      height: 4,
                                    ),
                                    Text(
                                      c.checkInTime.value,
                                      style: const TextStyle(
                                          color: Colors.white, fontSize: 20),
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Absen Pulang',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(
                                      height: 4,
                                    ),
                                    Text(
                                      c.checkOutTime.value,
                                      style: const TextStyle(
                                          color: Colors.white, fontSize: 20),
                                    ),
                                  ],
                                ),
                                InkWell(
                                    onTap: c.openAttendance,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: const Color.fromARGB(
                                            255, 110, 150, 186),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: const Column(children: [
                                        Icon(
                                          Icons.alarm,
                                          size: 50,
                                          color: WHITE,
                                        ),
                                        Text(
                                          "Absen",
                                          style: TextStyle(
                                              fontSize: 12, color: WHITE),
                                        )
                                      ]),
                                    )),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      Card(
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          color: GRAY1,
                          shape: const RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(16))),
                          child: Container(
                            padding: const EdgeInsets.all(24),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  children: [
                                    GestureDetector(
                                        onTap: () =>
                                            Get.toNamed("/attendance/record"),
                                        child: Container(
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            color: MAIN_COLOR,
                                            borderRadius:
                                                BorderRadius.circular(90),
                                          ),
                                          child: const Icon(
                                            Icons.list_alt,
                                            size: 40,
                                            color: Colors.white,
                                          ),
                                        )),
                                    const SizedBox(
                                      height: 8,
                                    ),
                                    const Text(
                                      'Riwayat\nAbsensi',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    GestureDetector(
                                      onTap: () => Get.toNamed("/finance"),
                                      child: Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: MAIN_COLOR,
                                          borderRadius:
                                              BorderRadius.circular(90),
                                        ),
                                        child: const Icon(
                                          Icons.account_balance_wallet,
                                          size: 40,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 8,
                                    ),
                                    const Text(
                                      'Keuangan',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    GestureDetector(
                                      onTap: () =>
                                          Get.toNamed("/time-off/list"),
                                      child: Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: MAIN_COLOR,
                                          borderRadius:
                                              BorderRadius.circular(90),
                                        ),
                                        child: const Icon(
                                          Icons.access_time,
                                          size: 40,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 8,
                                    ),
                                    const Text(
                                      'Cuti',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    GestureDetector(
                                      onTap: () => Get.toNamed("/payslip/list"),
                                      child: Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: MAIN_COLOR,
                                          borderRadius:
                                              BorderRadius.circular(90),
                                        ),
                                        child: const Icon(
                                          Icons.credit_card,
                                          size: 40,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 8,
                                    ),
                                    const Text(
                                      'Slip Gaji',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          )),
                      const SizedBox(
                        height: 8,
                      ),
                      Container(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Staf',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            GestureDetector(
                                onTap: () => Get.toNamed("/overtime/list"),
                                child: Card(
                                  color: GRAY1,
                                  shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(16))),
                                  child: Container(
                                    padding: const EdgeInsets.all(24),
                                    child: const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Icon(
                                              PhosphorIcons.alarm_fill,
                                              size: 24,
                                              color: Color(0xFF2196F3),
                                            ),
                                            SizedBox(
                                              width: 16,
                                            ),
                                            Text(
                                              'Lembur',
                                              style: TextStyle(
                                                fontSize: 16,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Icon(
                                          Icons.arrow_forward_ios,
                                          size: 16,
                                          color: GRAY9,
                                        ),
                                      ],
                                    ),
                                  ),
                                )),
                            const SizedBox(
                              height: 8,
                            ),
                            GestureDetector(
                              onTap: () => Get.toNamed("/reimbursement/list"),
                              child: Card(
                                  color: GRAY1,
                                  shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(16))),
                                  child: Container(
                                    padding: const EdgeInsets.all(24),
                                    child: const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.receipt_long,
                                              size: 24,
                                              color: GREEN6,
                                            ),
                                            SizedBox(
                                              width: 16,
                                            ),
                                            Text(
                                              'Penggantian Biaya',
                                              style: TextStyle(
                                                fontSize: 16,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Icon(
                                          Icons.arrow_forward_ios,
                                          size: 16,
                                          color: GRAY9,
                                        ),
                                      ],
                                    ),
                                  )),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            GestureDetector(
                              onTap: () => Get.toNamed("/reschedule/list"),
                              child: Card(
                                  color: GRAY1,
                                  shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(16))),
                                  child: Container(
                                    padding: const EdgeInsets.all(24),
                                    child: const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.calendar_month_rounded,
                                              size: 24,
                                              color: MAIN_COLOR,
                                            ),
                                            SizedBox(
                                              width: 16,
                                            ),
                                            Text(
                                              'Reschedule',
                                              style: TextStyle(
                                                fontSize: 16,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Icon(
                                          Icons.arrow_forward_ios,
                                          size: 16,
                                          color: GRAY9,
                                        ),
                                      ],
                                    ),
                                  )),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            GestureDetector(
                              onTap: () => Get.toNamed("/shift-add/list"),
                              child: Card(
                                  color: GRAY1,
                                  shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(16))),
                                  child: Container(
                                    padding: const EdgeInsets.all(24),
                                    child: const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.calendar_view_week,
                                              size: 24,
                                              color: BLUE6,
                                            ),
                                            SizedBox(
                                              width: 16,
                                            ),
                                            Text(
                                              'Tambah shift',
                                              style: TextStyle(
                                                fontSize: 16,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Icon(
                                          Icons.arrow_forward_ios,
                                          size: 16,
                                          color: GRAY9,
                                        ),
                                      ],
                                    ),
                                  )),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )))));
  }
}
