import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/controllers/document/documentFormController.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';

class DocumentFormView extends GetView<DocumentFormController> {
  const DocumentFormView({super.key});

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
              'Ajukan Dokumen',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            elevation: 0,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: c.formKey,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    // Nama Dokumen
                    TextFormField(
                      controller: c.nameController,
                      onChanged: (value) => c.name.value = value,
                      maxLines: 1,
                      decoration: InputDecoration(
                        labelText: 'Nama Dokumen',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Masukkan Nama Dokumen';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          border: Border.all(color: GRAY9, width: 1),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(16))),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Lampiran",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                    width: 140,
                                    child: Text(
                                      c.file.value == ""
                                          ? "Tidak ada lampiran yang dipilih"
                                          : c.file.value,
                                      overflow: TextOverflow.ellipsis,
                                    )),
                                SizedBox(
                                    height: 50,
                                    child: ElevatedButton(
                                      onPressed: c.pickFile,
                                      child: const Text(
                                        'Lampiran',
                                        style: TextStyle(fontSize: 14),
                                      ),
                                    )),
                              ])
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SizedBox(
                            height: 50,
                            child: ElevatedButton(
                              onPressed: c.cancel,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: GRAY2,
                              ),
                              child: const Text(
                                'Batal',
                                style: TextStyle(fontSize: 16),
                              ),
                            )),
                        const SizedBox(
                          width: 16,
                        ),
                        SizedBox(
                            height: 50,
                            child: ElevatedButton(
                              onPressed: c.showConfirmDialog,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: MAIN_COLOR,
                              ),
                              child: const Text(
                                'Ajukan',
                                style: TextStyle(fontSize: 16, color: WHITE),
                              ),
                            )),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        )));
  }
}
