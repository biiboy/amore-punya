import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/controllers/overtime/overtimeDetailController.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class OvertimeDetailView extends GetView<OvertimeDetailController> {
  const OvertimeDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    var c = controller; // Inisialisasi controller

    return Obx(() => Scaffold(
          appBar: AppBar(
            surfaceTintColor: Colors.white,
            backgroundColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
            title: const Text(
              'Detail Lembur',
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
                      "Tanggal",
                      Text(
                        formatDate("${c.data["date"]}"),
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView(
                      "Jam Mulai",
                      Text(
                        formatTime(c.data["time_started"]),
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView(
                      "Jam Berakhir",
                      Text(
                        formatTime("${c.data["time_ended"]}"),
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView(
                      "Catatan",
                      Text(
                        "${c.data["message"] ?? "-"}",
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView("Status",
                      StatusBox("${c.data["approval_status_label"]}")),
                  _buildDataView(
                      "Disubmit Pada",
                      Text(
                        formatDateTime(c.data["created_at"], addition: GMT),
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView(
                      "Disetujui Pada",
                      Text(
                        c.data["date_approval"] != null
                            ? formatDate(c.data["date_approval"])
                            : "-",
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
                      "Gambar Sebelum",
                      c.data["attachment_url"] != '' &&
                              c.data["attachment_url"] != null
                          ? Image.network(c.data['attachment_url'])
                          : const Text(
                              "-",
                              style: TextStyle(
                                  fontWeight: FontWeight.w600, color: GRAY9),
                            )),
                  /*  _buildDataView(
                      "Gambar Setelah",
                      c.data["after_image"] != null
                          ? Image.network(
                              "https://dev-hrm.amoreanimalclinic.com/timeoffs/${c.data["after_image"]}")
                          : const Text(
                              "-",
                              style: TextStyle(
                                  fontWeight: FontWeight.w600, color: GRAY9),
                            )),*/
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
