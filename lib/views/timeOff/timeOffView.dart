import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class TimeOffView extends GetView {
  const TimeOffView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        title: const Text(
          'Cuti',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
      ),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: WHITE,
            child: InkWell(
              onTap: () => Get.toNamed("/time-off/list"),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.blue,
                      ),
                      child: const Icon(Icons.calendar_today, color: WHITE),
                    ),
                    const SizedBox(
                      width: 16,
                    ),
                    const Text('Cuti / Sakit / Izin'),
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
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: WHITE,
            child: InkWell(
              onTap: () => Get.toNamed("/reschedule/list"),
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
                      child: const Icon(Icons.calendar_month_rounded,
                          color: WHITE),
                    ),
                    const SizedBox(
                      width: 16,
                    ),
                    const Text('Reschedule'),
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
