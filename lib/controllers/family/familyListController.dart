import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:get/get.dart';

class FamilyListController extends GetxController {
  final data = [].obs;
  //{ "id": "222", "name": "AAA", "relation": "BBB", "contact": "ssss", "address": "www", }

  var oLoading = true.obs;

  late final ApiProvider apiProvider;
  FamilyListController({required this.apiProvider});

  @override
  void onInit() {
    super.onInit();
    oLoading(false);
    getData();
  }

  void openForm() async {
    var result = await Get.toNamed("/family/form");
    if (result != null) {
      getData();
    }
  }

  void confirmDeleteDialog({required String id, required String name}) async {
    var result = await showConfirm(
        message: 'Anda Yakin ingin menghapus keluarga ($name)?');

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
        await apiProvider.accessApi(path: '/family/$id', method: "DELETE");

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
    var response = await apiProvider.accessApi(path: '/family', method: "GET");

    if (response['success'] == true) {
      data.value = response["data"];
    }

    oLoading.value = false;
  }
}
