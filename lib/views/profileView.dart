import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/api.config.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/controllers/profileController.dart';
import 'package:amore_hris_android/provider/api.provider.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_phosphor_icons/flutter_phosphor_icons.dart';

import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:pinput/pinput.dart';

class ProfileView extends GetView {
  const ProfileView({super.key});

  ProfileController initController() {
    Get.lazyPut(() => ApiProvider());
    return Get.put(ProfileController(apiProvider: Get.find()));
  }

  @override
  Widget build(BuildContext context) {
    var c = initController();

    Future<void> refreshData() async {
      // Wrap c.ini() in a Future to ensure it returns a Future
      await Future(() => c.init(wLoading: false));
    }

    return Obx(() => LoadingOverlay(
        opacity: 0.5,
        color: GRAY2,
        isLoading: c.loadingMessage.value != "",
        progressIndicator: overlayLoading(text: "Mohon Tunggu.."),
        child: Scaffold(
            extendBodyBehindAppBar: true,
            backgroundColor: BACKGROUND,
            appBar: AppBar(
              automaticallyImplyLeading: false,
              systemOverlayStyle: SystemUiOverlayStyle.dark,
              backgroundColor: Colors.transparent,
              elevation: 0,
              surfaceTintColor: Colors.white,
            ),
            body: RefreshIndicator(
              onRefresh: refreshData,
              child: SingleChildScrollView(
                child: Container(
                  margin: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 40,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // --- PERUBAHAN ---
                          // Membungkus CircleAvatar dengan GestureDetector
                          GestureDetector(
                            onTap: c.showAvatarModal, // Memanggil modal
                            child: Stack(
                              children: [
                                CircleAvatar(
                                  radius: 25,
                                  backgroundImage: NetworkImage(c.avatar.value),
                                  backgroundColor: GRAY6,
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                    padding: const EdgeInsets.all(2),
                                    decoration: const BoxDecoration(
                                      color: MAIN_COLOR,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.camera_alt,
                                      color: Colors.white,
                                      size: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // --- AKHIR PERUBAHAN ---
                          const SizedBox(width: 16),

                          // Nama
                          Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width * 0.7,
                                    child: Text(
                                      c.name.value,
                                      style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold),
                                    )),
                                const SizedBox(width: 8),

                                // Email
                                SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width * 0.7,
                                    child: Text(
                                      c.email.value,
                                      style: const TextStyle(
                                          fontSize: 16, color: Colors.grey),
                                    ))
                              ]),
                        ],
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      Card(
                          child: Container(
                              margin: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 16),
                              child: Column(
                                children: [
                                  Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text("Detail Karyawan",
                                              style: TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold)),
                                          SizedBox(
                                              width: 50,
                                              child: ElevatedButton(
                                                onPressed: c.openPersonalForm,
                                                style: ElevatedButton.styleFrom(
                                                  shape: const CircleBorder(),
                                                  padding: const EdgeInsets.all(
                                                      8), // Menyesuaikan padding agar ikon terlihat baik
                                                  backgroundColor: MAIN_COLOR,
                                                ),
                                                child: const Icon(
                                                  Icons.edit,
                                                  size:
                                                      18, // Menyesuaikan ukuran ikon agar sesuai dengan tombol
                                                  color: Colors
                                                      .white, // Warna ikon (opsional)
                                                ),
                                              )),
                                        ],
                                      )),
                                  _buildRow('Nama Lengkap', c.name.value),
                                  _buildRow('ID Karyawan', c.idKaryawan.value),
                                  _buildRow('NIK', c.nik.value),
                                  _buildRow('Sisa Cuti', c.sisaCuti.value),
                                  _buildRow('Kewarganegaraan',
                                      c.kewarganegaraan.value),
                                  _buildRow('Status Pernikahan',
                                      c.statusPernikahan.value),
                                  _buildRow(
                                      'Tanggal Lahir',
                                      formatDate(
                                          c.tanggalLahir.value.toString())),
                                  _buildRow(
                                      'Jenis Kelamin', c.jenisKelamin.value),
                                  _buildRow('Nama Ibu Kandung',
                                      c.namaIbuKandung.value),
                                  _buildRow('NPWP', c.npwp.value,
                                      wLine: false),
                                ],
                              ))),
                      const SizedBox(
                        height: 24,
                      ),
                      Card(
                          child: Container(
                              margin: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 16),
                              child: Column(
                                children: [
                                  Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text("Detail Kontak",
                                              style: TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold)),
                                          SizedBox(
                                              width: 50,
                                              child: ElevatedButton(
                                                onPressed: c.openContactForm,
                                                style: ElevatedButton.styleFrom(
                                                  shape: const CircleBorder(),
                                                  padding: const EdgeInsets.all(
                                                      8), // Menyesuaikan padding agar ikon terlihat baik
                                                  backgroundColor: MAIN_COLOR,
                                                ),
                                                child: const Icon(
                                                  Icons.edit,
                                                  size:
                                                      18, // Menyesuaikan ukuran ikon agar sesuai dengan tombol
                                                  color: Colors
                                                      .white, // Warna ikon (opsional)
                                                ),
                                              )),
                                        ],
                                      )),
                                  _buildRow('Alamat', c.alamat.value),
                                  _buildRow('Provinsi', c.provinsi.value),
                                  _buildRow('Kota/Kab', c.kotaKab.value),
                                  _buildRow('Kecamatan', c.kecamatan.value),
                                  _buildRow('Kelurahan', c.kelurahan.value),
                                  _buildRow('Kode Pos', c.kodePos.value),
                                  _buildRow('RT/RW', c.rtRw.value),
                                  _buildRow('Telpon', c.telepon.value,
                                      wLine: false),
                                ],
                              ))),
                      const SizedBox(
                        height: 24,
                      ),
                      Card(
                          child: Container(
                              margin: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 16),
                              child: Column(
                                children: [
                                  Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      child: const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text("Detail Akun Bank",
                                              style: TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold)),
                                        ],
                                      )),
                                  _buildRow('Nama Bank', c.namaBank.value),
                                  _buildRow('No Rekening', c.noRekening.value),
                                  _buildRow('Atas Nama', c.atasNama.value,
                                      wLine: false),
                                  _buildRow(
                                      'Gaji Pokok',
                                      !c.showSalary.value
                                          ? (c.gajiPokok.value != 0
                                              ? "********"
                                              : "")
                                          : convertToIdr(c.gajiPokok.value, 0),
                                      extra: c.gajiPokok.value == 0
                                          ? Container()
                                          : InkWell(
                                              child: c.showSalary.value
                                                  ? Icon(PhosphorIcons.eye)
                                                  : Icon(
                                                      PhosphorIcons.eye_slash),
                                              onTap: () {
                                                if (!c.showSalary.value) {
                                                  c.showPinInputModal(context);
                                                } else {
                                                  c.showSalary.value = false;
                                                }
                                              },
                                            ),
                                      wLine: false),
                                ],
                              ))),
                      const SizedBox(
                        height: 24,
                      ),
                      Card(
                          child: Container(
                              margin: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 16),
                              child: Column(
                                children: [
                                  Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      child: const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text("Jadwal Kerja",
                                              style: TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold)),
                                        ],
                                      )),
                                  _buildRow('Minggu', c.sunday.value),
                                  _buildRow('Senin', c.monday.value),
                                  _buildRow('Selasa', c.tuesday.value),
                                  _buildRow('Rabu', c.wednesday.value),
                                  _buildRow('Kamis', c.thursday.value),
                                  _buildRow('Jumat', c.friday.value),
                                  _buildRow('Sabtu', c.saturday.value,
                                      wLine: false),
                                ],
                              ))),
                      const SizedBox(
                        height: 12,
                      ),
                      Card(
                        child: InkWell(
                          // Agar Card bisa di-tap
                          onTap: () => Get.toNamed('/document/list'),
                          child: const Padding(
                            padding: EdgeInsets.all(16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Manajemen Dokumen'),
                                Icon(
                                  Icons.arrow_right,
                                  size: 26,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Card(
                        child: InkWell(
                          onTap: () => Get.toNamed('/family/list'),
                          child: const Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Keluarga'),
                                Icon(
                                  Icons.arrow_right,
                                  size: 26,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Card(
                        child: InkWell(
                          onTap: () => Get.toNamed('/education/list'),
                          child: const Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Pendidikan'),
                                Icon(
                                  Icons.arrow_right,
                                  size: 26,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Card(
                        child: InkWell(
                          onTap: () => Get.toNamed('/password/change'),
                          child: const Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Ganti Password'),
                                Icon(
                                  Icons.arrow_right,
                                  size: 26,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      c.allowChangeImageCompare.value
                          ? Card(
                              child: InkWell(
                                onTap: () =>
                                    Get.toNamed('/take-selfie', arguments: 1),
                                child: const Padding(
                                  padding: EdgeInsets.all(16.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('Ganti Wajah Pembanding'),
                                      Icon(
                                        Icons.arrow_right,
                                        size: 26,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                          : Container(),
                      const SizedBox(
                        height: 12,
                      ),
                      SizedBox(
                          height: 60,
                          width: double.infinity,
                          child: ElevatedButton(
                              onPressed: c.showConfirmDialog,
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                      16), // Ubah nilai ini untuk mengatur radius border
                                ),
                                backgroundColor: MAIN_COLOR,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16.0),
                                textStyle: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.logout,
                                      color: WHITE,
                                    ),
                                    SizedBox(
                                      width: 8,
                                    ),
                                    Text(
                                      "Keluar",
                                      style: TextStyle(color: WHITE),
                                    ),
                                  ]))),
                      const SizedBox(
                        height: 12,
                      ),
                      Text(
                        "Version ${c.version.value} $VERSION",
                        style: const TextStyle(
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ))));
  }
}

Widget _buildRow(String label, String value,
    {bool wLine = true, Widget? extra}) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 16),
    decoration: BoxDecoration(
      border: Border(
        bottom: BorderSide(color: Colors.grey[300]!, width: wLine ? 1.0 : 0.0),
      ),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      // Align items to the top
      children: <Widget>[
        Expanded(
          child: Text(label,
              style:
                  const TextStyle(fontWeight: FontWeight.w100, color: GRAY4)),
        ),
        const SizedBox(width: 16),
        Expanded(
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
              Expanded(
                  child: Text(
                value,
                textAlign: TextAlign.end,
                style: TextStyle(
                    color: value == 'Libur' ? Colors.red : Colors.black),
              )),
              extra ?? Container()
            ])),
      ],
    ),
  );
}
