import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';

class TimeOffDetailController extends GetxController {
  final data = {}.obs;
  var arg = Get.arguments;

  @override
  void onInit() {
    super.onInit();
    data.value = arg;

    log(jsonEncode(data));
  }
}
