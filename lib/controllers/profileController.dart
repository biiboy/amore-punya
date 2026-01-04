import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/provider/api.provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_phosphor_icons/flutter_phosphor_icons.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path/path.dart' as p;
import 'package:pinput/pinput.dart';

class ProfileController extends GetxController {
  final picker = ImagePicker();
  var text = "ini profile".obs;
  var loadingMessage = "".obs;

  var showSalary = false.obs;

  var allowChangeImageCompare = false.obs;
  var avatar = 'https://hrm.amoreanimalclinic.com/images/logo.png'
      .obs; // Ganti dengan URL gambar asli atau aset lokal
  var name = ''.obs;
  var email = ''.obs;
  var userId = ''.obs;
  var idKaryawan = ''.obs;
  var nik = ''.obs;
  var sisaCuti = ''.obs;
  var kewarganegaraan = ''.obs;
  var statusPernikahan = ''.obs;
  var tanggalLahir = ''.obs;
  var jenisKelamin = ''.obs;

  var namaIbuKandung = ''.obs;
  var npwp = ''.obs;

  // Variabel untuk detail kontak
  var alamat = ''.obs;
  var provinsi = ''.obs;
  var kotaKab = ''.obs;
  var kecamatan = ''.obs;
  var kelurahan = ''.obs;
  var kodePos = ''.obs;
  var rtRw = ''.obs;
  var telepon = ''.obs;

  // Variabel untuk detail rekening bank
  var namaBank = ''.obs;
  var noRekening = ''.obs;
  var atasNama = ''.obs;
  var gajiPokok = 0.obs;

  var sunday = ''.obs;
  var monday = ''.obs;
  var tuesday = ''.obs;
  var wednesday = ''.obs;
  var thursday = ''.obs;
  var friday = ''.obs;
  var saturday = ''.obs;
  var version = ''.obs;

  late final ApiProvider apiProvider;
  ProfileController({required this.apiProvider});

  void showConfirmDialog() async {
    var result =
        await showConfirm(message: 'Are you sure you want to \n sign out?');

    if (result == 1) {
      signOut();
    }
  }

  @override
  void onInit() {
    super.onInit();
    init();
    var jwt = GetStorage().read('_token');
    log("JWT:" + jwt);
  }

  void init({bool wLoading = true}) async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    version(packageInfo.version);
    if (wLoading) {
      loadingMessage("Mohon tunggu...");
    }

    try {
      await getUser();
      await getSchedules();
      await getprofile();

      // ignore: empty_catches
    } catch (e, stack) {
      print(stack);
    }

    loadingMessage("");
  }

  getUser() async {
    var response = await apiProvider.accessApi(path: '/user', method: "GET");

    if (response['success'] == true) {
      name(response["name"]);
      email(response["email"]);
      userId(response['karyawan_id'].toString());
      allowChangeImageCompare(response['allow_change_image_compare']);
    }
  }

  getprofile() async {
    try {
      var response =
          await apiProvider.accessApi(path: '/profile', method: "GET");

      if (response['success'] == true) {
        var employee = response["data"];
        log(jsonEncode(employee));
        //avatar(employee["avatar"]);

        idKaryawan(employee["id"].toString());
        sisaCuti(employee["sisa_cuti"] != null
            ? employee["sisa_cuti"].toString()
            : '-');
        kewarganegaraan(employee["kewarganegaraan"] ?? "Indonesia");
        nik(employee['nik'] ?? '');
        statusPernikahan(employee["status_pernikahan"]);
        tanggalLahir(employee["tanggal_lahir"]);
        jenisKelamin(employee["jenis_kelamin"]);
        namaIbuKandung(employee["nama_ibu_kandung"] ?? '');
        npwp(employee["npwp"] ?? '');
        alamat(employee["alamat"]);

        kodePos(employee["kode_pos"]);
        rtRw("${employee["rt"]}/${employee["rw"]}");

        telepon(employee["telpon"]);
        print(employee['bank_accounts']);
        if (employee['bank_accounts'][0] != null) {
          var accountBank = employee["bank_accounts"][0];

          namaBank.value = accountBank["ref_bank"]['name'];
          noRekening.value = accountBank["account_number"];
          atasNama.value = accountBank["holder_name"];
        }
        if (employee['gaji_pokok'] != null) {
          gajiPokok(employee['gaji_pokok']);
        }

        if (employee["profile_image_url"] != null) {
          avatar(
              "https://hrm.amoreanimalclinic.com/storage/${employee["profile_image_url"]}");
        }

        provinsi("${employee["id_card_province"]["name"]}");
        kotaKab("${employee["id_card_city"]["name"]}");
        kecamatan("${employee["id_card_district"]["name"]}");
        if (employee["id_card_village"] != null) {
          kelurahan("${employee["id_card_village"]["name"]}");
        }
      }
    } catch (e, stack) {
      print(stack);
    }
  }

  getSchedules() async {
    var response =
        await apiProvider.accessApi(path: '/schedules', method: "GET");

    if (response['success'] == true) {
      log(jsonEncode(response["data"]));
      sunday.value = parsingTimeSchedule(response['data'], "Minggu");
      monday.value = parsingTimeSchedule(response['data'], "Senin");
      tuesday.value = parsingTimeSchedule(response['data'], "Selasa");
      wednesday.value = parsingTimeSchedule(response['data'], "Rabu");
      thursday.value = parsingTimeSchedule(response['data'], "Kamis");
      friday.value = parsingTimeSchedule(response['data'], "Jumat");
      saturday.value = parsingTimeSchedule(response['data'], "Sabtu");
    }
  }

  String parsingTimeSchedule(List response, String day) {
    var result = "";
    log("${response.length} data");

    try {
      for (var obj in response) {
        if (obj['shift']['is_day_off'] == false &&
            "${obj['day_text']}" == day) {
          log("data ${obj['day_text']}: ${obj['shift']['time_started']} - ${obj['shift']['time_ended']}");
          result =
              "${obj['shift']['time_started'].toString().substring(0, 5)} - ${obj['shift']['time_ended'].toString().substring(0, 5)}";
        }
      }

      /*
      var start = response["shift"]["start_time"] ?? "";
      var end = response["shift"]["end_time"] ?? "";

      String userIds = response['user_ids'].toString();
      List<String> ids = [userIds];
      if (userIds.contains(',')) {
        ids = userIds.split(',');
      }

      if (ids.contains(userId.value)) {
        result =
            "${start.toString().substring(0, 5)} - ${end.toString().substring(0, 5)}";

        if (start == "" || end == "") {
          result = "Libur";
        }
      }
      */
    } catch (e, stack) {
      if (kDebugMode) {
        print(e.toString());
        print(stack);
      }
    }

    return result == "" ? "Libur" : result;
  }

  openPersonalForm() async {
    var result =
        await Get.toNamed("/profile/personal-details", arguments: userId.value);
    if (result != null) {
      init();
    }
  }

  openContactForm() async {
    var result =
        await Get.toNamed("/profile/contact-details", arguments: userId.value);
    if (result != null) {
      init();
    }
  }

  showPinInputModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        String pinInput = '';
        return AlertDialog(
          title: Text('Masukkan PIN'),
          content: SizedBox(
              height: 100,
              child: Pinput(
                length: 4,
                obscureText: true,
                pinAnimationType: PinAnimationType.slide,
                defaultPinTheme: const PinTheme(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(),
                ),
                cursor: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: 56,
                      height: 3,
                      decoration: BoxDecoration(
                        color: GRAY9,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ],
                ),
                submittedPinTheme: const PinTheme(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border(
                          bottom: BorderSide(width: 2, color: MAIN_COLOR),
                        ))),
                preFilledWidget: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: 56,
                      height: 3,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ],
                ),
                onCompleted: (pin) async {
                  Get.back();
                  pinInput = pin;
                  loadingMessage.value = "Memeriksa pin";
                  Map body = {
                    "pin_code": pin,
                  };

                  var response = await apiProvider.accessApi(
                      path: '/pin/validate', body: body);

                  if (response['success'] == true) {
                    showSalary.value = true;
                  } else {
                    showToast(response['message']);
                  }

                  loadingMessage.value = "";
                },
              )),
          actions: [
            TextButton(
              onPressed: () {
                Get.back(); // Tutup modal tanpa melakukan apa-apa
              },
              child: Text('Batal'),
            ),
          ],
        );
      },
    );
  }

  // --- PERUBAHAN ---
  // Mengganti `changeAvatar` dengan modal dan logika upload yang benar
  void showAvatarModal() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        child: Wrap(
          spacing: 8.0,
          runSpacing: 8.0,
          children: <Widget>[
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: Center(
                child: Text(
                  "Ganti Foto Profil",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(PhosphorIcons.image, color: MAIN_COLOR),
              title: const Text('Ambil dari Galeri'),
              onTap: () {
                Get.back(); // Tutup bottom sheet
                _uploadAvatar(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(PhosphorIcons.camera, color: MAIN_COLOR),
              title: const Text('Ambil dari Kamera'),
              onTap: () {
                Get.back(); // Tutup bottom sheet
                _uploadAvatar(ImageSource.camera);
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _uploadAvatar(ImageSource source) async {
    loadingMessage.value = "Uploading...";
    try {
      XFile? pickedFile =
          await picker.pickImage(source: source, imageQuality: 60);

      if (pickedFile != null) {
        final avatarName = p.basename(pickedFile.path);
        final formData = FormData({
          // Key harus 'avatar' sesuai dengan API Laravel
          "avatar": MultipartFile(File(pickedFile.path), filename: avatarName)
        });

        // Endpoint harus '/user/avatar' sesuai dengan routes/api.php
        var response = await apiProvider.accessMultipart(
            path: '/user/avatar', body: formData);

        if (response["success"] == true) {
          showToast("Avatar berhasil diubah", success: true, title: "Sukses");
          // Update avatar URL dari response API
          if (response["data"] != null &&
              response["data"]["image_url"] != null) {
            avatar(response["data"]["image_url"]);
          }
        } else {
          showToast(response["message"] ?? "Upload gagal");
        }
      }
    } catch (e) {
      log(e.toString());
      showToast("Tidak bisa mengakses gambar".tr, success: false);
    }

    loadingMessage.value = "";
  }
  // --- AKHIR PERUBAHAN ---

  void signOut() async {
    loadingMessage.value = "Signing out...";
    var response = await apiProvider.accessApi(path: '/logout');

    if (response['success'] == true) {
      GetStorage().remove("_token");
      Get.offAllNamed('/login');
    } else {
      showToast("Sign out gagal");
    }

    loadingMessage.value = "";
  }
}
