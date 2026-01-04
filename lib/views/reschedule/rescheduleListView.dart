import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/configs/helper.dart';

import 'package:amore_hris_android/controllers/reschedule/rescheduleListController.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class RescheduleListView extends GetView<RescheduleListController> {
  const RescheduleListView({super.key});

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
              'Reschedule',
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
                    "Reschedule",
                    textAlign: TextAlign.start,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  width: double.infinity,
                  child: Text(
                    "Daftar Reschedule Karyawan",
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
                  ),
                  child: const Text(
                    'Buat Reschedule',
                    style: TextStyle(color: WHITE),
                  ),
                ),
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
                                  return GestureDetector(
                                      onTap: () => {},
                                      child: Container(
                                          margin: EdgeInsets.only(
                                              top: index == 0 ? 16 : 0,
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
                                                StatusBox(
                                                    "${item['approval_status_label']}"),
                                                SizedBox(
                                                  height: 8,
                                                ),
                                                Text(
                                                  "Pindah ke jadwal ${item['approver']['name'] ?? ''} \n${formatDate(item['switch_date']!)}, ${formatTime(item['requested_shift']['time_started']!)} - ${formatTime(item['requested_shift']['time_ended']!)}",
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 14),
                                                ),
                                                const SizedBox(
                                                  height: 8,
                                                ),
                                                Text(
                                                  "Dibuat ${formatDate("${item['created_at']}")}",
                                                  style: const TextStyle(
                                                      color: GRAY6,
                                                      fontSize: 10),
                                                ),
                                                !isDateInThePast(
                                                        item['switch_date']!)
                                                    ? Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .end,
                                                        children: [
                                                          SizedBox(
                                                              height: 30,
                                                              child:
                                                                  ElevatedButton(
                                                                onPressed: () =>
                                                                    c.confirmDeleteDialog(
                                                                        id: item['id']
                                                                            .toString(),
                                                                        name:
                                                                            "Jadwal ${item['approver'] != null ? item['approver']['name'] : ''} - ${formatDate(item['switch_date']!)}"),
                                                                style: ElevatedButton
                                                                    .styleFrom(
                                                                  backgroundColor:
                                                                      RED6,
                                                                ),
                                                                child:
                                                                    const Text(
                                                                  'Batalkan',
                                                                  style: TextStyle(
                                                                      fontSize:
                                                                          14,
                                                                      color:
                                                                          WHITE),
                                                                ),
                                                              )),
                                                        ],
                                                      )
                                                    : Container(),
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
