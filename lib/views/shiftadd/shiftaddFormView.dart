import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';

import 'package:amore_hris_android/controllers/shiftadd/shiftAddFormController.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';

class ShiftAddFormView extends GetView<ShiftAddFormController> {
  const ShiftAddFormView({super.key});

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
              'Ajukan Penambahan Shift',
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

                    // Tanggal
                    TextFormField(
                      readOnly: true, // Agar tidak bisa diedit langsung
                      onTap: c.chooseDate, // Membuka DatePicker saat di-tap
                      controller: c.dateController,
                      decoration: InputDecoration(
                        labelText: 'Tanggal',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                              16.0), // Tambahkan border radius di sini
                        ),
                        suffixIcon: const Icon(Icons.calendar_today),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Pilih tanggal';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      readOnly: true, // Agar tidak bisa diedit langsung
                      onTap:
                          c.chooseTimeStart, // Membuka DatePicker saat di-tap
                      controller: c.timeStartController,
                      decoration: InputDecoration(
                        labelText: 'Jam Mulai',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                              16.0), // Tambahkan border radius di sini
                        ),
                        suffixIcon: const Icon(Icons.access_time),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Pilih jam mulai';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      readOnly: true, // Agar tidak bisa diedit langsung
                      onTap: c.chooseTimeEnd, // Membuka DatePicker saat di-tap
                      controller: c.timeEndController,
                      decoration: InputDecoration(
                        labelText: 'Jam Berakhir',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                              16.0), // Tambahkan border radius di sini
                        ),
                        suffixIcon: const Icon(Icons.access_time),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Pilih jam berakhir';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    InkWell(
                        onTap: c.openEmployeeList,
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                              border: Border.all(color: GRAY9, width: 1),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(16))),
                          padding: EdgeInsets.all(16),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Menggantikan"),
                                SizedBox(
                                  height: 16,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    c.karyawanID.value == ''
                                        ? Text(
                                            'Pilih Karyawan',
                                            style: TextStyle(
                                                color: GRAY4, fontSize: 16),
                                          )
                                        : Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                                Text(
                                                  c.karyawanName.value,
                                                  style: TextStyle(
                                                      color: GRAY6,
                                                      fontSize: 16),
                                                ),
                                                Text(
                                                  c.karyawanBranch.value,
                                                  style: TextStyle(
                                                      color: GRAY6,
                                                      fontSize: 14),
                                                )
                                              ]),
                                    Icon(Icons.arrow_forward_ios)
                                  ],
                                ),
                                SizedBox(
                                  height: 8,
                                ),
                              ]),
                        )),
                    const SizedBox(height: 16),
                    // Catatan
                    TextFormField(
                      controller: c
                          .noteController, // Gunakan controller yang sudah dibuat
                      onChanged: (value) => c.note.value = value,
                      maxLines: 3,
                      decoration: InputDecoration(
                        labelText: 'Catatan',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                              16.0), // Tambahkan border radius di sini
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Masukkan catatan';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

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
