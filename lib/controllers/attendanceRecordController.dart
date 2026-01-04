import 'dart:developer';

import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class AttendanceRecordController extends GetxController {
  final attendanceList = []
      .obs; // {'date': 19, 'day': 'Sun', 'checkIn': '17:08:05', 'checkOut': '17:16:08'},
  var oLoading = true.obs;

  var items = <String>[].obs;
  var currentPage = 1.obs;
  var totalPage = 1.obs;

  var start = ''.obs;
  var end = ''.obs;

  late final ApiProvider apiProvider;
  AttendanceRecordController({required this.apiProvider});

  final RefreshController refreshController = RefreshController();

  @override
  void onInit() {
    super.onInit();

    DateTime now = DateTime.now();
    DateTime lastMonth = DateTime(now.year, now.month - 1, now.day);
    start.value =
        '${lastMonth.year}-${lastMonth.month.toString().padLeft(2, '0')}-${lastMonth.day.toString().padLeft(2, '0')}';
    end.value =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

    getData();
  }

  Future<void> pickDateRange(BuildContext context) async {
    DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      start.value =
          '${picked.start.year}-${picked.start.month.toString().padLeft(2, '0')}-${picked.start.day.toString().padLeft(2, '0')}';
      end.value =
          '${picked.end.year}-${picked.end.month.toString().padLeft(2, '0')}-${picked.end.day.toString().padLeft(2, '0')}';

      onRefresh();
    }
  }

  void openForgot() async {
    var result = await Get.toNamed("/attendance/forgot");
    if (result != null) {
      getData();
    }
  }

  onRefresh() async {
    attendanceList.clear();
    currentPage.value = 1;
    await getData(isRefresh: true);
    refreshController.refreshCompleted();
  }

  void onLoading() async {
    currentPage.value++;

    await getData();

    refreshController.loadComplete();
  }

  getData({bool isRefresh = false}) async {
    try {
      oLoading.value = true;
      var response = await apiProvider.accessApi(
          path:
              '/attendance/history?page=${currentPage.value}&start_date=${start.value}&end_date=${end.value}',
          method: "GET");

      if (response['success'] == true) {
        for (var row in response["data"]['data']) {
          var exdate = extractDateAndMonth(row['date']);
          var diffLate = "";
          try {
            if (row['is_late'] == true) {
              // Pastikan kedua nilai waktu ada sebelum mencoba menghitung
              if (row['shift']['time_started'] != null &&
                  row['time_started'] != null) {
                diffLate = calculateTimeDifference(
                    row['shift']['time_started']!, row['time_started']!);
              }
            }
          } catch (e) {
            print(e);
          }

          attendanceList.add({
            'date': exdate['dateAsInteger'],
            'day': exdate['monthInIndonesian'],
            'checkIn': row['time_started'] ?? '',
            'checkOut': row['time_ended'] ?? '',
            'reason_forgot_clock_in': row['reason_forgot_clock_in'],
            'reason_forgot_clock_out': row['reason_forgot_clock_out'],
            'is_late': row['is_late'],
            'late': diffLate,
          });
        }

        totalPage.value = response["data"]['last_page'];
      }

      oLoading.value = false;
    } catch (e) {
      print(e);
    }
  }
}
