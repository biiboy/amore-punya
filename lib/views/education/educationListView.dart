import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/controllers/education/educationListController.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';

class EducationListView extends GetView<EducationListController> {
  const EducationListView({super.key});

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
              'Pendidikan',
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
                    "Pendidikan",
                    textAlign: TextAlign.start,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  width: double.infinity,
                  child: Text(
                    "Riwayat Pendidikan",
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
                    'Tambah Pendidikan',
                    style: TextStyle(color: WHITE),
                  ),
                ),
                const SizedBox(height: 20), // Jarak antara tombol dan daftar
                Expanded(
                  child: Obx(() {
                    if (c.data.isEmpty && !c.oLoading.value) {
                      return Container();
                    }

                    return ListView.builder(
                      itemCount: c.data.length,
                      itemBuilder: (context, index) {
                        final item = c.data[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              border: Border.all(color: GRAY3, width: 1),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(16))),
                          child: Column(children: [
                            _buildDataView(
                                "Institusi",
                                Text(
                                  item['institute'].toString(),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: GRAY9),
                                )),
                            _buildDataView(
                                "Jurusan",
                                Text(
                                  item['major'].toString(),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: GRAY9),
                                )),
                            _buildDataView(
                                "Gelar",
                                Text(
                                  item['degree'].toString(),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: GRAY9),
                                )),
                            _buildDataView(
                                "Tahun",
                                Text(
                                  item['year'].toString(),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: GRAY9),
                                )),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                SizedBox(
                                    height: 50,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        openUrl("${item['url']}");
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: BLUE6,
                                      ),
                                      child: const Text(
                                        'Unduh',
                                        style: TextStyle(
                                            fontSize: 16, color: WHITE),
                                      ),
                                    )),
                                const SizedBox(
                                  width: 16,
                                ),
                                SizedBox(
                                    height: 50,
                                    child: ElevatedButton(
                                      onPressed: () => c.confirmDeleteDialog(
                                          id: item['id'].toString(),
                                          name: item['institute'].toString()),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: RED6,
                                      ),
                                      child: const Text(
                                        'Hapus',
                                        style: TextStyle(
                                            fontSize: 16, color: WHITE),
                                      ),
                                    )),
                              ],
                            ),
                          ]),
                        );
                      },
                    );
                  }),
                ),
              ],
            ),
          ),
        )));
  }
}

Widget _buildDataView(String label, Widget content) {
  return Container(
      margin: const EdgeInsets.only(bottom: 12),
      width: double.infinity,
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: GRAY4, width: 1))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: GRAY6),
          ),
          const SizedBox(
            height: 8,
          ),
          content,
          const SizedBox(
            height: 8,
          ),
        ],
      ));
}
