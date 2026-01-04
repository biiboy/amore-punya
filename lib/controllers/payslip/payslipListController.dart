// ignore_for_file: unnecessary_overrides

import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class PayslipListController extends GetxController {
  final data = [].obs;
  var oLoading = false.obs;

  var currentPage = 1.obs;
  var totalPage = 1.obs;

  late final ApiProvider apiProvider;
  PayslipListController({required this.apiProvider});

  final RefreshController refreshController = RefreshController();

  @override
  void onInit() {
    super.onInit();
    getData();
  }

  onRefresh() async {
    // /oLoading.value = true;
    data.clear();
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
    var response =
        await apiProvider.accessApi(path: '/payrolls', method: "GET");

    if (response['success'] == true) {
      for (var row in response["data"]['data']) {
        data.add(row);
      }

      totalPage.value = response["data"]['last_page'];
    }

    oLoading.value = false;
  }
}
