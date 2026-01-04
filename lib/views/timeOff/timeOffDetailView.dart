import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/controllers/timeOff/timeOffDetailController.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class TimeOffDetailView extends GetView<TimeOffDetailController> {
  const TimeOffDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    var c = controller; // Inisialisasi controller

    return Obx(() => Scaffold(
          appBar: AppBar(
            surfaceTintColor: Colors.white,
            backgroundColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
            title: const Text(
              'Detail Cuti',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            elevation: 0,
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0), // Padding di sekeliling body
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildDataView(
                      "Tipe",
                      Text(
                        "${c.data['leave_type']['name']}",
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView(
                      "Deskripsi",
                      Text(
                        "${c.data['description']}",
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  c.data["replacement_employee"] != null
                      ? _buildDataView(
                          "Karyawan yang digantikan",
                          Text(
                            "${c.data["replacement_employee"]["name"]}",
                            style: const TextStyle(
                                fontWeight: FontWeight.w600, color: GRAY9),
                          ))
                      : Container(),
                  _buildDataView(
                      "Tanggal Mulai",
                      Text(
                        formatDate("${c.data["start_date"]}"),
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView(
                      "Tanggal Selesai",
                      Text(
                        formatDate("${c.data["end_date"]}"),
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  /*  _buildDataView(
                      "Pesan",
                      Text(
                        "${c.data["message"] ?? "-"}",
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),*/

                  _buildDataView("Status",
                      StatusBox("${c.data['approval_status_label']}")),
                  _buildDataView(
                      "Disetujui Pada",
                      Text(
                        c.data['date_approval'] != null
                            ? formatDate(c.data['date_approval'])
                            : "-",
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView(
                      "Disubmit Pada",
                      Text(
                        formatDateTime(c.data["created_at"], addition: GMT),
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView(
                      "Catatan Respon",
                      Text(
                        "${c.data["message_approval"] ?? "-"}",
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView(
                      "Lampiran",
                      c.data["attachment_url"] != null &&
                              c.data["attachment_url"] != ''
                          ? Image.network(c.data["attachment_url"])
                          : const Text(
                              "-",
                              style: TextStyle(
                                  fontWeight: FontWeight.w600, color: GRAY9),
                            )),
                ],
              ),
            ),
          ),
        ));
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
