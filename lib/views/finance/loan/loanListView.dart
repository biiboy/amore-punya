import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/controllers/finance/loan/loanListController.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../../configs/helper.dart';

class LoanListView extends GetView<LoanListController> {
  const LoanListView({super.key});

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
              'Pinjaman',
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
                    "Pinjaman",
                    textAlign: TextAlign.start,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  width: double.infinity,
                  child: Text(
                    "Daftar permohonan pinjaman",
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
                    'Ajukan Pinjaman',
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
                                      onTap: () => Get.toNamed("/loan/detail",
                                          arguments: item),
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
                                                Container(
                                                    width:
                                                        MediaQuery.of(context)
                                                            .size
                                                            .width,
                                                    child: Text(
                                                      formatDate(
                                                          item['request_date']),
                                                      textAlign: TextAlign.end,
                                                      style: const TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    )),
                                                Text(
                                                  "${item['description']}",
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                Text(
                                                  convertToIdr(
                                                      double.parse(
                                                          item['amount']),
                                                      0),
                                                  style: const TextStyle(
                                                      color: GRAY6),
                                                ),
                                                const SizedBox(
                                                  height: 16,
                                                ),
                                                Container(
                                                  padding:
                                                      const EdgeInsets.all(8),
                                                  decoration: BoxDecoration(
                                                      color: item['approval_status_label'] ==
                                                              "Ditolak"
                                                          ? RED6
                                                          : item['approval_status_label'] ==
                                                                  "Disetujui"
                                                              ? GREEN6
                                                              : YELLOW6,
                                                      borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(
                                                                  8))),
                                                  child: Text(
                                                    "${item['approval_status_label']}",
                                                    style: TextStyle(
                                                        color: item['approval_status_label'] ==
                                                                "Ditolak"
                                                            ? WHITE
                                                            : item['approval_status_label'] ==
                                                                    "Disetujui"
                                                                ? WHITE
                                                                : WHITE,
                                                        fontSize: 12),
                                                  ),
                                                ),
                                                item['approval_status'] == 3
                                                    ? Container(
                                                        width: MediaQuery.of(
                                                                context)
                                                            .size
                                                            .width,
                                                        alignment:
                                                            Alignment.topRight,
                                                        child: SizedBox(
                                                            height: 40,
                                                            child:
                                                                ElevatedButton(
                                                              onPressed: () => c
                                                                  .confirmDeleteDialog(
                                                                      id: item[
                                                                              'id']
                                                                          .toString(),
                                                                      name:
                                                                          "ini"),
                                                              style:
                                                                  ElevatedButton
                                                                      .styleFrom(
                                                                backgroundColor:
                                                                    RED6,
                                                              ),
                                                              child: const Text(
                                                                'Hapus',
                                                                style: TextStyle(
                                                                    fontSize:
                                                                        16,
                                                                    color:
                                                                        WHITE),
                                                              ),
                                                            )))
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
