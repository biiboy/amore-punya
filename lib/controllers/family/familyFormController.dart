import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FamilyFormController extends GetxController {
  // Variabel-variabel dari gambar
  var loadingMessage = "".obs;

  var name = ''.obs;
  var relation = ''.obs;
  var contact = ''.obs;
  var address = ''.obs;

  final nameController = TextEditingController();
  final relationController = TextEditingController();
  final contactController = TextEditingController();
  final addressController = TextEditingController();

  // GlobalKey untuk validasi form
  final formKey = GlobalKey<FormState>();

  late final ApiProvider apiProvider;
  FamilyFormController({required this.apiProvider});

  void showConfirmDialog() async {
    var result =
        await showConfirm(message: 'Anda Yakin ingin menambahkan keluarga?');

    if (result == 1) {
      submit();
    }
  }

  @override
  void onInit() {
    super.onInit();
    nameController.text = name.value;
    relationController.text = relation.value;
    contactController.text = contact.value;
    addressController.text = address.value;
  }

  @override
  void onClose() {
    nameController.dispose();
    relationController.dispose();
    contactController.dispose();
    addressController.dispose();

    super.onClose();
  }

  // Fungsi untuk submit form
  submit() async {
    FocusScope.of(Get.context!).unfocus();

    if (formKey.currentState!.validate()) {
      loadingMessage("Submitting data...");

      Map body = {
        "name": name.value,
        "relation": relation.value,
        "contact": contact.value,
        "address": address.value,
      };

      var response = await apiProvider.accessApi(
        path: '/family',
        body: body,
      );
      loadingMessage("");

      if (response["success"] == true) {
        Get.back(result: "success");
        showToast(response["message"], success: true, title: "Success");
        return;
      }

      showToast(response["message"]);
    }
  }

  void cancel() {
    Get.back(); // Kembali ke halaman sebelumnya
  }
}
