import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/controllers/finance/reimbursement/reimbursementFormController.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';

class ReimbursementFormView extends GetView<ReimbursementFormController> {
  const ReimbursementFormView({super.key});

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
              'Ajukan Penggantian Biaya',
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
                    // Nama Penggantian Biaya
                    TextFormField(
                      controller: c.nameController,
                      onChanged: (value) => c.name.value = value,
                      maxLines: 1,
                      decoration: InputDecoration(
                        labelText: 'Nama Penggantian Biaya',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Masukkan Nama Penggantian Biaya';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    // Deskripsi
                    TextFormField(
                      controller: c.descriptionController,
                      onChanged: (value) => c.description.value = value,
                      maxLines: 1,
                      decoration: InputDecoration(
                        labelText: 'Deskripsi',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Masukkan Deskripsi';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    // Jumlah
                    TextFormField(
                      controller: c.amountController,
                      onChanged: (value) {
                        // Format angka dengan pemisah ribuan setiap kali input berubah
                        if (value.isNotEmpty) {
                          // Hapus semua karakter non-digit (termasuk titik yang sudah ada)
                          String digitsOnly =
                              value.replaceAll(RegExp(r'[^\d]'), '');

                          // Format dengan pemisah ribuan
                          String formatted = "";
                          for (int i = 0; i < digitsOnly.length; i++) {
                            if (i > 0 && (digitsOnly.length - i) % 3 == 0) {
                              formatted += ".";
                            }
                            formatted += digitsOnly[i];
                          }

                          // Update controller dengan nilai yang sudah diformat
                          // Simpan posisi kursor
                          int cursorPosition =
                              c.amountController.selection.start;
                          // Hitung perbedaan panjang untuk menyesuaikan posisi kursor
                          int lengthDiff = formatted.length - value.length;

                          c.amountController.text = formatted;
                          c.amount.value =
                              digitsOnly; // Simpan nilai asli tanpa pemisah untuk kalkulasi

                          // Setel ulang posisi kursor dengan memperhitungkan perubahan panjang
                          c.amountController.selection =
                              TextSelection.fromPosition(
                            TextPosition(offset: cursorPosition + lengthDiff),
                          );
                        } else {
                          c.amount.value = value;
                        }
                      },
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      maxLines: 1,
                      decoration: InputDecoration(
                        prefix: const Text("Rp."),
                        labelText: 'Jumlah',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Masukkan Jumlah';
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
                                'Kirim',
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
