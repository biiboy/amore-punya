import 'dart:developer';

import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';

class HomeController extends GetxController {
  var name = "".obs;
  var dateTimeNow = "".obs;
  var checkInTime = '--:--'.obs;
  var checkOutTime = '--:--'.obs;
  var oLoading = true.obs;
  var day = "".obs;
  var date = "".obs;

  late final ApiProvider apiProvider;
  HomeController({required this.apiProvider});

  @override
  void onInit() {
    super.onInit();

    init();
    dateTimeNow(DateFormat('EEEE, dd-MMM-yyyy', 'id')
        .format(DateTime.now().toUtc().toLocal()));
    day(DateFormat('EEE', 'id').format(DateTime.now().toUtc().toLocal()));
    date(DateFormat('dd', 'id').format(DateTime.now().toUtc().toLocal()));
  }

  void init() async {
    //oLoading(true);
    await getUser();
    await getAttendance();
    oLoading(false);
  }

  getUser() async {
    var response = await apiProvider.accessApi(path: '/user', method: "GET");

    if (response['success'] == true) {
      name(response['employee']["name"]);
      var oldemail = GetStorage().read("_email");
      if (oldemail == null) {
        log("email saved");
        GetStorage().write("_email", response['email']);
      }
      /*
      var box = GetStorage();
      if (box.read("face_recognition_url") == null) {
        box.write("face_recognition_url", response['image']);
      }

      if (box.read("face_recognition") == null) {
        var faceRecognition = await convertImageUrlToBase64(
            "https://dev-hrm.amoreanimalclinic.com/absences/1723984797.jpg");
        box.write("face_recognition", faceRecognition);
      }

      if (box.read("face_recognition_url") != response['image']) {
        var faceRecognition = await convertImageUrlToBase64(
            "https://dev-hrm.amoreanimalclinic.com/absences/1723984797.jpg");
        box.write("face_recognition", faceRecognition);
        box.write("face_recognition_url", response['image']);
      }
      */
    }
  }

  openAttendance() async {
    await Get.toNamed("/attendance");
    getAttendance();
  }

  getAttendance() async {
    try {
      var response =
          await apiProvider.accessApi(path: '/attendance', method: "GET");

      if (response['success'] == true) {
        checkInTime.value = response['data']['time_started'] != null
            ? response['data']['time_started'].toString().substring(0, 5)
            : "--:--";
        checkOutTime.value = response['data']['time_ended'] != null
            ? response['data']['time_ended'].toString().substring(0, 5)
            : "--:--";
      }
    } catch (e) {}
  }
}
