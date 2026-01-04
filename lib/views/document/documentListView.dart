import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/controllers/document/documentListController.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';

class DocumentListView extends GetView<DocumentListController> {
  const DocumentListView({super.key});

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
              'Manajemen Dokumen',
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
                    "Manajemen Dokumen",
                    textAlign: TextAlign.start,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  width: double.infinity,
                  child: Text(
                    "Daftar Dokumen Karyawan",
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
                    'Tambah Dokumen',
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
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(16))),
                            child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${item['name']}",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const Spacer(),
                                  InkWell(
                                      onTap: () {
                                        openUrl("${item['url']}");
                                      },
                                      child: const Icon(
                                        Icons.download,
                                        color: BLUE6,
                                        size: 24,
                                      )),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  InkWell(
                                      onTap: () => c.confirmDeleteDialog(
                                          id: item["id"].toString(),
                                          name: item["name"].toString()),
                                      child: const Icon(
                                        Icons.delete,
                                        color: RED6,
                                        size: 24,
                                      ))
                                ]));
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
