import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class FinanceView extends GetView {
  const FinanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        title: const Text(
          'Keuangan',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(
            height: 8,
          ),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            color: WHITE,
            child: InkWell(
              onTap: () => Get.toNamed("/loan/list"),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.green,
                      ),
                      child: const Icon(Icons.money, color: WHITE),
                    ),
                    const SizedBox(
                      width: 16,
                    ),
                    const Text('Pinjaman'),
                    const Spacer(),
                    const Icon(
                      Icons.chevron_right,
                      size: 26,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 12,
          ),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            color: WHITE,
            child: InkWell(
              onTap: () => Get.toNamed("/reimbursement/list"),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: MAIN_COLOR,
                      ),
                      child: const Icon(Icons.receipt, color: WHITE),
                    ),
                    const SizedBox(
                      width: 16,
                    ),
                    const Text('Penggantian Biaya'),
                    const Spacer(),
                    const Icon(
                      Icons.chevron_right,
                      size: 26,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
