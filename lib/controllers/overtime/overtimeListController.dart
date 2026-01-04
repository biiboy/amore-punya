import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class OvertimeListController extends GetxController {
  final data = [].obs;
  var oLoading = true.obs;
  var currentPage = 1.obs;
  var totalPage = 1.obs;

  late final ApiProvider apiProvider;
  OvertimeListController({required this.apiProvider});

  final RefreshController refreshController = RefreshController();

  @override
  void onInit() {
    super.onInit();
    getData();
  }

  onRefresh() async {
    //oLoading.value = true;
    data.clear();
    currentPage.value = 1;
    await getData();
    refreshController.refreshCompleted();
  }

  void onLoading() async {
    currentPage.value++;
    await getData();
    refreshController.loadComplete();
  }

  void openForm() async {
    var result = await Get.toNamed("/overtime/form");
    if (result != null) {
      onRefresh();
    }
  }

  getData() async {
    var response = await apiProvider.accessApi(
        path: '/overtime?overtime_type_id=1', method: "GET");

    if (response['success'] == true) {
      for (var row in response["data"]['data']) {
        data.add(row);
      }
      totalPage.value = response["data"]['last_page'];
    }

    oLoading.value = false;
  }
}
