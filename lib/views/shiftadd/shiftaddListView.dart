import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/configs/helper.dart';

import 'package:amore_hris_android/controllers/shiftadd/shiftAddListController.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class ShiftAddListView extends GetView<ShiftAddListController> {
  const ShiftAddListView({super.key});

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
              'Penambahan Shift',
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
                    "Penambahan Shift",
                    textAlign: TextAlign.start,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  width: double.infinity,
                  child: Text(
                    "Daftar permohonan Penambahan Shift",
                    style: TextStyle(fontSize: 18, color: GRAY4),
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                ElevatedButton(
                  onPressed: c.openForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MAIN_COLOR,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24)),
                  ), // Fungsi untuk "Ajukan Penambahan Shift"
                  child: const Text(
                    'Ajukan Penambahan Shift',
                    style: TextStyle(color: WHITE),
                  ),
                ),
                const SizedBox(height: 20), // Jarak antara tombol dan daftar
                Expanded(
                  child: Obx(() {
                    return SmartRefresher(
                        controller: controller.refreshController,
                        onLoading: controller.onLoading,
                        enablePullDown: true,
                        enablePullUp:
                            controller.currentPage.value < c.totalPage.value,
                        onRefresh: controller.onRefresh,
                        child: c.data.isEmpty && !c.oLoading.value
                            ? Container()
                            : ListView.builder(
                                itemCount: c.data.length,
                                itemBuilder: (context, index) {
                                  final item = c.data[index];
                                  return item['overtime_type_id'] != 2
                                      ? Container()
                                      : GestureDetector(
                                          onTap: () => Get.toNamed(
                                              "/shift-add/detail",
                                              arguments: item),
                                          child: Container(
                                              margin: const EdgeInsets.only(
                                                  bottom: 16),
                                              padding: const EdgeInsets.all(16),
                                              decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color: GRAY3, width: 1),
                                                  borderRadius:
                                                      const BorderRadius.all(
                                                          Radius.circular(16))),
                                              child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "${formatDate("${item['date']}")}, ${formatTime(item['time_started'])} - ${formatTime(item['time_ended'])} \nmenggantikan ${item['replacement_employee']['name'].toString()} ",
                                                      style: const TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                    const SizedBox(
                                                      height: 16,
                                                    ),
                                                    StatusBox(
                                                        "${item['approval_status_label']}")
                                                  ])));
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
