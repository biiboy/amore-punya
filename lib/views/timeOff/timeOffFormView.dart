import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';

import 'package:amore_hris_android/controllers/timeOff/timeOffFormController.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';

class TimeOffFormView extends GetView<TimeOffFormController> {
  const TimeOffFormView({super.key});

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
              'Ajukan Cuti',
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
                    // Tipe Cuti
                    DropdownButtonFormField<String>(
                      value: c.type.value,
                      items: c.typeList.map((type) {
                        return DropdownMenuItem(
                          value: type["id"].toString(),
                          child: Text(type["name"],
                              style: TextStyle(
                                  color: type["id"].toString() == ""
                                      ? GRAY4
                                      : GRAY9)),
                        );
                      }).toList(),
                      onChanged: (value) {
                        c.type.value = value!;
                        c.dateStart.value = "";
                        c.dateStartController.text = "";
                        c.dateEnd.value = "";
                        c.dateEndController.text = "";
                      },
                      decoration: InputDecoration(
                        labelText: 'Tipe Cuti',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                              16.0), // Tambahkan border radius di sini
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Pilih Tipe Cuti';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Tanggal Mulai
                    TextFormField(
                      readOnly: true, // Agar tidak bisa diedit langsung
                      onTap:
                          c.chooseDateStart, // Membuka DatePicker saat di-tap
                      controller: c.dateStartController,
                      decoration: InputDecoration(
                        labelText: 'Tanggal Mulai',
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
                          return 'Pilih tanggal mulai';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Tanggal Selesai
                    TextFormField(
                      readOnly: true, // Agar tidak bisa diedit langsung
                      onTap: c.chooseDateEnd, // Membuka DatePicker saat di-tap
                      controller: c.dateEndController,
                      decoration: InputDecoration(
                        labelText: 'Tanggal Selesai',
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
                          return 'Pilih tanggal selesai';
                        }
                        return null;
                      },
                    ),
                    c.type.value == ""
                        ? Container()
                        : const SizedBox(height: 16),
                    c.type.value == ""
                        ? Container()
                        : InkWell(
                            onTap: c.openEmployeeList,
                            child: Container(
                              width: MediaQuery.of(context).size.width,
                              decoration: BoxDecoration(
                                  border: Border.all(color: GRAY9, width: 1),
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(16))),
                              padding: EdgeInsets.all(16),
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Digantikan oleh"),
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
