import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/controllers/payslip/payslipListController.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class PayslipListView extends GetView<PayslipListController> {
  const PayslipListView({super.key});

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
              'Payslip',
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
                const SizedBox(
                  width: double.infinity,
                  child: Text(
                    "Payslip",
                    textAlign: TextAlign.start,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  width: double.infinity,
                  child: Text(
                    "Daftar Payslip Karyawan",
                    style: TextStyle(fontSize: 18, color: GRAY4),
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                Expanded(
                  child: Obx(() {
                    return SmartRefresher(
                        controller: controller.refreshController,
                        enablePullDown: true,
                        enablePullUp:
                            controller.currentPage.value < c.totalPage.value,
                        onRefresh: controller.onRefresh,
                        onLoading: controller.onLoading,
                        child: c.data.isEmpty && !c.oLoading.value
                            ? Container()
                            : ListView.builder(
                                itemCount: c.data.length,
                                itemBuilder: (context, index) {
                                  final item = c.data[index];
                                  return Container(
                                      margin: const EdgeInsets.only(bottom: 16),
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                          border: Border.all(
                                              color: GRAY3, width: 1),
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(16))),
                                      child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Periode ${formatDate(item['start_date'].toString().substring(0, 10))} - ${formatDate(item['end_date'].toString().substring(0, 10))}",
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            Text(
                                              "Net salary: ${convertToIdr(double.tryParse(item['net_salary']), 0)}",
                                              style:
                                                  const TextStyle(color: GRAY6),
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            Container(
                                              padding: const EdgeInsets.all(8),
                                              decoration: const BoxDecoration(
                                                  color: GREEN4,
                                                  borderRadius:
                                                      BorderRadius.all(
                                                          Radius.circular(8))),
                                              child: Text(
                                                "${item['status']}",
                                                style: const TextStyle(
                                                    color: GREEN9,
                                                    fontSize: 12),
                                              ),
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                SizedBox(
                                                    height: 30,
                                                    child: ElevatedButton(
                                                      onPressed: () =>
                                                          Get.toNamed('/pdf',
                                                              arguments: {
                                                            'url': item[
                                                                'payroll_url'],
                                                            'name':
                                                                "Periode ${formatDate(item['start_date'].toString().substring(0, 10))} - ${formatDate(item['end_date'].toString().substring(0, 10))}"
                                                          }),
                                                      style: ElevatedButton
                                                          .styleFrom(
                                                        backgroundColor: RED6,
                                                      ),
                                                      child: const Text(
                                                        'Lihat',
                                                        style: TextStyle(
                                                            fontSize: 14,
                                                            color: WHITE),
                                                      ),
                                                    )),
                                              ],
                                            )
                                          ]));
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
