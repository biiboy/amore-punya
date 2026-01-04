import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/controllers/payslip/payslipDetailController.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class PayslipDetailView extends GetView<PayslipDetailController> {
  const PayslipDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    var c = controller; // Inisialisasi controller

    return Obx(() => Scaffold(
          appBar: AppBar(
            surfaceTintColor: Colors.white,
            backgroundColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
            title: const Text(
              'Detail Payslip',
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
                      "Nama Payslip",
                      Text(
                        "${c.data["title"]}",
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView(
                      "Tanggal",
                      Text(
                        formatDate("${c.data["date"]}"),
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView(
                      "Deskripsi",
                      Text(
                        "${c.data["description"]}",
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView(
                      "Jumlah",
                      Text(
                        convertToIdr(c.data["amount"], 0),
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView("Status", StatusBox("${c.data["status"]}")),
                  _buildDataView(
                      "Catatan Respon",
                      Text(
                        "${c.data["message_approval"] ?? "-"}",
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView(
                      "Lampiran",
                      c.data["attachment"] != null
                          ? Image.network(
                              "https://dev-hrm.amoreanimalclinic.com/image/loan/${c.data["attachment"]}")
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
