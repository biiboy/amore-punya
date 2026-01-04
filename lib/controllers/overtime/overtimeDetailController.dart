import 'package:get/get.dart';

class OvertimeDetailController extends GetxController {
  final data = {}.obs;
  var arg = Get.arguments;

  @override
  void onInit() {
    super.onInit();
    data.value = arg;
  }
}
