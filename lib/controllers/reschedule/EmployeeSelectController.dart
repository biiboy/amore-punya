import 'dart:async';

import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class EmployeeSelectController extends GetxController {
  final employeeList = [].obs;
  var oLoading = true.obs;

  var currentPage = 1.obs;
  var totalPage = 1.obs;
  var filter = "".obs;
  var userId = ''.obs;

  Timer? _debounce;

  late final ApiProvider apiProvider;
  EmployeeSelectController({required this.apiProvider});

  final RefreshController refreshController = RefreshController();

  @override
  void onInit() {
    super.onInit();
    userId.value = Get.arguments ?? "";
    getData();
  }

  @override
  void onClose() {
    _debounce?.cancel();
    refreshController.dispose();
    super.onClose();
  }

  void onSearchChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      employeeList.clear();
      currentPage.value = 1;
      filter.value = query;
      oLoading.value = true;
      getData();
    });
  }

  onRefresh() async {
    refreshController.refreshCompleted();
    employeeList.clear();
    currentPage.value = 1;
    await getData(isRefresh: true);
  }

  void onLoading() async {
    currentPage.value++;

    await getData();

    refreshController.loadComplete();
  }

  getData({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        oLoading.value = true;
      }
      var response = await apiProvider.accessApi(
          path: '/employees?page=${currentPage.value}&name=${filter.value}',
          method: "GET");

      if (response['success'] == true) {
        for (var row in response["data"]['data']) {
          var branch = "";
          if (row['branch_id'] != null) {
            branch = row['branch_company'] != null
                ? row['branch_company']['lokasi']
                : '';
          }

          employeeList.add({
            'id': row['id'],
            'name': row['name'],
            'branch': branch,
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
