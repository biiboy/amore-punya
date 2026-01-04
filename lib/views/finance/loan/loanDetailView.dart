import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/controllers/finance/loan/loanDetailController.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class LoanDetailView extends GetView<LoanDetailController> {
  const LoanDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    var c = controller; // Inisialisasi controller

    return Obx(() => Scaffold(
          appBar: AppBar(
            surfaceTintColor: Colors.white,
            backgroundColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
            title: const Text(
              'Detail Pinjaman',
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
                      "Termin",
                      Text(
                        "${c.data["monthly_term"]} bulan",
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView(
                      "Tanggal",
                      Text(
                        formatDate("${c.data["request_date"]}"),
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView(
                      "Keterangan",
                      Text(
                        "${c.data["description"]}",
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView(
                      "Jumlah",
                      Text(
                        convertToIdr(double.parse(c.data['amount']), 0),
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, color: GRAY9),
                      )),
                  _buildDataView(
                      "Sisa Pinjaman",
                      Text(
                        convertToIdr(c.data['remaining_amount'], 0),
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
                      "Catatan Respon",
                      Text(
                        "${c.data["message_approval"] ?? "-"}",
                        style: const TextStyle(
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
