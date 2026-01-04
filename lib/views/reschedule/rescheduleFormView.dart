import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/controllers/reschedule/rescheduleFormController.dart';
import 'package:dropdown_search/dropdown_search.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';

class RescheduleFormView extends GetView<RescheduleFormController> {
  const RescheduleFormView({super.key});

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
              'Ajukan Reschedule',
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
                                Text("Karyawan yang ditukar shiftnya"),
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
                    Container(
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                          border: Border.all(color: GRAY9, width: 1),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(16))),
                      padding: EdgeInsets.all(16),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Shift yang ditukar"),
                            SizedBox(
                              height: c.originShiftId.value == '' ||
                                      c.replaceShiftId.value == ''
                                  ? 0
                                  : 16,
                            ),
                            c.originShiftId.value == '' ||
                                    c.replaceShiftId.value == ''
                                ? SizedBox(
                                    height: 80,
                                    child: Center(
                                      child: Text(
                                        'Tidak ada shift yang bisa ditukar',
                                        style: TextStyle(
                                            color: GRAY4,
                                            fontStyle: FontStyle.italic),
                                      ),
                                    ))
                                : Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                        Text(
                                          '${formatDate(c.date.value)}\n${c.originShift.value} ke ${c.replaceShift.value}',
                                          style: TextStyle(
                                              color: GRAY6, fontSize: 16),
                                        ),
                                        Icon(Icons.rotate_90_degrees_ccw)
                                      ])
                          ]),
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
                              onPressed: c.originShiftId.value == '' ||
                                      c.replaceShiftId.value == ''
                                  ? null
                                  : c.showConfirmDialog,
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
