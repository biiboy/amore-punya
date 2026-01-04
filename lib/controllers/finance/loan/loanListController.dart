import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class LoanListController extends GetxController {
  final data = [].obs;
  var oLoading = true.obs;
  var currentPage = 1.obs;
  var totalPage = 1.obs;

  late final ApiProvider apiProvider;
  LoanListController({required this.apiProvider});

  final RefreshController refreshController = RefreshController();

  @override
  // ignore: unnecessary_overrides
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
    var result = await Get.toNamed("/loan/form");
    if (result != null) {
      onRefresh();
    }
  }

  void confirmDeleteDialog({required String id, required String name}) async {
    var result =
        await showConfirm(message: 'Anda Yakin ingin menghapus $name?');

    if (result == 1) {
      delete(id);
    }
  }

  delete(String id) async {
    oLoading(true);

    Map body = {
      "id": id,
    };

    var response =
        await apiProvider.accessApi(path: '/loan/$id', method: "DELETE");

    oLoading(false);

    if (response["success"] == true) {
      onRefresh();
      showToast(response["message"], success: true, title: "Success");
      return;
    }

    showToast(response["message"]);
  }

  getData() async {
    var response = await apiProvider.accessApi(
        path: '/loan?page=${currentPage.value}', method: "GET");

    if (response['success'] == true) {
      for (var row in response["data"]['data']) {
        data.add(row);
      }
      totalPage.value = response["data"]['last_page'];
    }

    oLoading.value = false;
  }
}
