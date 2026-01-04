import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PersonalFormController extends GetxController {
  // Variabel-variabel dari gambar

  var id = "".obs;
  var loadingMessage = "".obs;
  var name = ''.obs; // Default ke "Check In"
  var employeeId = ''.obs;
  var nationality = 'Indonesia'.obs;
  var countryId = ''.obs;
  var maritalStatus = 'Menikah'.obs;
  var birthOfDate = ''.obs;
  var gender = 'LAKI'.obs;
  var nik = ''.obs;
  var motherMaidenName = ''.obs;
  var npwp = ''.obs;
  var countryList = [].obs;

  final nameController = TextEditingController();
  final birthOfDateController = TextEditingController();
  final employeeIdController = TextEditingController();
  final nikController = TextEditingController();
  final motherMaidenNameController = TextEditingController();
  final npwpController = TextEditingController();

  // GlobalKey untuk validasi form
  final formKey = GlobalKey<FormState>();

  late final ApiProvider apiProvider;
  PersonalFormController({required this.apiProvider});

  @override
  void onInit() {
    super.onInit();
    id.value = Get.arguments;
    init();
  }

  init() async {
    loadingMessage("Mohon tunggu...");
    await getprofile();
    await getCountry();
    loadingMessage("");
  }

  getCountry() async {
    loadingMessage("Mohon tunggu...");
    var data = [];
    var response =
        await apiProvider.accessApi(path: '/countries', method: "GET");
    if (response['success'] == true) {
      var data = response["data"];

      countryList(data);
    }

    data.insert(0, {"id": "", "name": "Pilih Negara"});

    loadingMessage("");
  }

  getprofile() async {
    var response = await apiProvider.accessApi(path: '/profile', method: "GET");

    if (response['success'] == true) {
      var employee = response["data"];
      employeeId(employee["id"].toString());
      nik(employee["nik"] ?? '');
      name(employee["name"]);
      maritalStatus(employee["status_pernikahan"]);
      birthOfDate(DateFormat('yyyy-MM-dd', 'id').format(DateTime.parse(employee["tanggal_lahir"])));
      gender(employee["jenis_kelamin"]);
      nationality(employee["kewarganegaraan"] ?? "Indonesia");
      countryId(employee['id_card_country_id'].toString());
      motherMaidenName(employee["nama_ibu_kandung"] ?? '');
      npwp(employee["npwp"] ?? '');

      nameController.text = name.value;
      nikController.text = nik.value;
      birthOfDateController.text = birthOfDate.value;
      employeeIdController.text = employeeId.value;
      motherMaidenNameController.text = motherMaidenName.value;
      npwpController.text = npwp.value;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    birthOfDateController.dispose();
    employeeIdController.dispose();
    motherMaidenNameController.dispose();
    npwpController.dispose();
    super.onClose();
  }

  // Fungsi untuk submit form
  void submit() async {
    FocusScope.of(Get.context!).unfocus();
    if (formKey.currentState!.validate()) {
      loadingMessage("Submitting data...");
      var body = {
        "name": name.value,
        "employee": {
          "name": name.value,
          "nik": nik.value,
          "status_pernikahan": maritalStatus.value,
          "jenis_kelamin": gender.value,
          "kewarganegaraan": countryId.value,
          "tanggal_lahir": birthOfDate.value,
          "nama_ibu_kandung": motherMaidenName.value,
          "npwp": npwp.value,
        }
      };

      // ignore: avoid_print
      print(body);
      var response = await apiProvider.accessApi(
          path: '/profile/update-personal', body: body, method: "POST");

      loadingMessage("");
      if (response["success"] == true) {
        Get.back(result: "success");
        showToast(response["message"], success: true, title: "Success");
        return;
      }

      showToast(response["message"]);
    }
  }

  void chooseDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: Get.context!,
      initialDate: DateTime.now().toUtc().toLocal(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2101),
    );
    if (pickedDate != null) {
      birthOfDate.value = DateFormat('yyyy-MM-dd', 'id').format(pickedDate);
      birthOfDateController.text = birthOfDate.value;
    }
  }

  void cancel() {
    Get.back(); // Kembali ke halaman sebelumnya
  }
}
