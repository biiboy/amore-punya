import 'package:get/get.dart';

class BottomMenuController extends GetxController {
  var tabIndex = 0.obs;
  var preBackpress = DateTime.now().toUtc().toLocal().obs;

  void changePage(int index) {
    tabIndex(index);
    update();
  }
}
