import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:get/get.dart';

class EducationListController extends GetxController {
  final data = [].obs;
  var oLoading = true.obs;
  // { "id": "222", "institute": "AAA", "major": "BBB", "degree": "ssss", "year": "www", "attachment": "1724886576.pdf"}

  late final ApiProvider apiProvider;
  EducationListController({required this.apiProvider});

  @override
  void onInit() {
    super.onInit();
    oLoading(false);
    getData();
  }

  void openForm() async {
    var result = await Get.toNamed("/education/form");
    if (result != null) {
      getData();
    }
  }

  void confirmDeleteDialog({required String id, required String name}) async {
    var result = await showConfirm(
        message: 'Anda Yakin ingin menghapus pendidikan $name?');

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
        await apiProvider.accessApi(path: '/education/$id', method: "DELETE");

    oLoading(false);

    if (response["success"] == true) {
      getData();
      showToast(response["message"], success: true, title: "Success");
      return;
    }

    showToast(response["message"]);
  }

  void getData() async {
    oLoading.value = true;
    var response =
        await apiProvider.accessApi(path: '/education', method: "GET");

    if (response['success'] == true) {
      data.value = response["data"];
    }

    oLoading.value = false;
  }
}
