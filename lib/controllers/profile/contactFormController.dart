import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ContactFormController extends GetxController {
  // Variabel-variabel dari gambar
  var id = "".obs;
  var loadingMessage = "".obs;
  var provinceId = ''.obs; // Default ke "Check In"
  var cityId = ''.obs;
  var districtId = ''.obs;
  var villageId = ''.obs;
  var postCode = ''.obs;
  var rtRw = ''.obs;
  var address = ''.obs;
  var phone = ''.obs;

  final postCodeController = TextEditingController();
  final rtRwController = TextEditingController();
  final addressController = TextEditingController();
  final phoneController = TextEditingController();

  // GlobalKey untuk validasi form
  final formKey = GlobalKey<FormState>();

  late final ApiProvider apiProvider;
  ContactFormController({required this.apiProvider});

  var provinceList = [].obs;
  var cityList = [].obs;
  var districtList = [].obs;
  var villageList = [].obs;

  @override
  void onInit() {
    super.onInit();
    id.value = Get.arguments;
    init();
  }

  init() async {
    loadingMessage("Mohon tunggu...");
    await getprofile();
    await getProvince();
    await getCity(provinceId.value);
    await getDistrict(cityId.value);
    await getVillage(districtId.value);
    loadingMessage("");
  }

  getProvince() async {
    var response =
        await apiProvider.accessApi(path: '/provinces', method: "GET");
    if (response['success'] == true) {
      var data = response["data"];
      data.insert(0, {"id": "", "name": "Pilih Provinsi"});
      provinceList(data);
    }
  }

  getCity(String id) async {
    loadingMessage("Mohon tunggu...");
    var response =
        await apiProvider.accessApi(path: '/cities/$id', method: "GET");
    if (response['success'] == true) {
      var data = response["data"];
      data.insert(0, {"id": "", "name": "Pilih Kabupaten/Kota"});
      cityList(data);
    }

    loadingMessage("");
  }

  getDistrict(String id) async {
    loadingMessage("Mohon tunggu...");
    var response =
        await apiProvider.accessApi(path: '/districts/$id', method: "GET");
    if (response['success'] == true) {
      var data = response["data"];
      data.insert(0, {"id": "", "name": "Pilih Kecamatan"});
      districtList(data);
    }
    loadingMessage("");
  }

  getVillage(String id) async {
    loadingMessage("Mohon tunggu...");
    var response =
        await apiProvider.accessApi(path: '/villages/$id', method: "GET");
    if (response['success'] == true) {
      var data = response["data"];
      data.insert(0, {"id": "", "name": "Pilih Kelurahan"});
      villageList(data);
    }
    loadingMessage("");
  }

  getprofile() async {
    var response = await apiProvider.accessApi(path: '/profile', method: "GET");

    if (response['success'] == true) {
      var employee = response["data"];
      provinceId(employee["province_id"]);
      cityId(employee["city_id"]);
      districtId(employee["district_id"]);
      villageId(employee["village_id"]);
      postCode(employee["kode_pos"]);
      rtRw("${employee["rt"]}/${employee["rw"]}");
      address(employee["alamat"]);
      phone(employee["telpon"]);

      postCodeController.text = postCode.value;
      rtRwController.text = rtRw.value;
      addressController.text = address.value;
      phoneController.text = phone.value;
    }
  }

  @override
  void onClose() {
    postCodeController.dispose();
    rtRwController.dispose();
    addressController.dispose();
    phoneController.dispose();
    super.onClose();
  }

  // Fungsi untuk submit form
  submit() async {
    FocusScope.of(Get.context!).unfocus();
    if (formKey.currentState!.validate()) {
      loadingMessage("Submitting data...");

      var rtwdata = rtRw.value.split("/");

      var body = {
        "employee": {
          "province_id": provinceId.value,
          "city_id": cityId.value,
          "district_id": districtId.value,
          "village_id": villageId.value,
          "kode_pos": postCode.value,
          "alamat": address.value,
          "telpon": phone.value,
          "rt": rtwdata[0],
          "rw": rtwdata[1]
        }
      };
      var response = await apiProvider.accessApi(
          path: '/profile/update-contact', body: body, method: "POST");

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
