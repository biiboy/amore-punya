import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';

import 'package:amore_hris_android/controllers/profile/contactFormController.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';

class ContactFormView extends GetView<ContactFormController> {
  const ContactFormView({super.key});

  @override
  Widget build(BuildContext context) {
    var c = controller;

    return Obx(() => LoadingOverlay(
        opacity: 0.5,
        color: GRAY6,
        isLoading: c.loadingMessage.value != "",
        progressIndicator: overlayLoading(text: c.loadingMessage.value),
        child: Scaffold(
          appBar: AppBar(
            surfaceTintColor: Colors.white,
            backgroundColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
            centerTitle: true,
            title: const Text(
              'Edit Detail Kontak',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            elevation: 0,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: c.formKey,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: c.provinceId.value,
                      items: c.provinceList.map((type) {
                        return DropdownMenuItem(
                          value: type["id"].toString(),
                          child: Text(
                            type["name"],
                            style: TextStyle(
                                color: type["id"].toString() == ""
                                    ? GRAY4
                                    : GRAY9),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        c.provinceId.value = value!;
                        c.getCity(value);
                        c.cityId("");
                        c.districtId("");
                        c.villageId("");
                      },
                      decoration: InputDecoration(
                        labelText: 'Pilih Provinsi',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                              16.0), // Tambahkan border radius di sini
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Pilih Provinsi';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: c.cityId.value,
                      items: c.cityList.map((type) {
                        return DropdownMenuItem(
                          value: type["id"].toString(),
                          child: Text(
                            type["name"],
                            style: TextStyle(
                                color: type["id"].toString() == ""
                                    ? GRAY4
                                    : GRAY9),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        c.cityId.value = value!;
                        c.getDistrict(value);
                        c.districtId("");
                        c.villageId("");
                      },
                      decoration: InputDecoration(
                        labelText: 'Kota/Kabupaten',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                              16.0), // Tambahkan border radius di sini
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Pilih Kota/Kabupaten';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: c.districtId.value,
                      items: c.districtList.map((type) {
                        return DropdownMenuItem(
                          value: type["id"].toString(),
                          child: Text(
                            type["name"],
                            style: TextStyle(
                                color: type["id"].toString() == ""
                                    ? GRAY4
                                    : GRAY9),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        c.districtId.value = value!;
                        c.getVillage(value);
                        c.villageId("");
                      },
                      decoration: InputDecoration(
                        labelText: 'Kecamatan',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                              16.0), // Tamb ahkan border radius di sini
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Pilih kecamatan';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: c.villageId.value,
                      items: c.villageList.map((type) {
                        return DropdownMenuItem(
                          value: type["id"].toString(),
                          child: Text(
                            type["name"],
                            style: TextStyle(
                                color: type["id"].toString() == ""
                                    ? GRAY4
                                    : GRAY9),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        c.villageId.value = value!;
                      },
                      decoration: InputDecoration(
                        labelText: 'Kelurahan',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                              16.0), // Tambahkan border radius di sini
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Pilih kelurahan';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: c
                          .postCodeController, // Gunakan controller yang sudah dibuat
                      onChanged: (value) => c.postCode.value = value,
                      maxLines: 1,
                      decoration: InputDecoration(
                        labelText: 'Kode Pos',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                              16.0), // Tambahkan border radius di sini
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Masukkan Kode Pos';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: c
                          .rtRwController, // Gunakan controller yang sudah dibuat
                      onChanged: (value) => c.rtRw.value = value,
                      maxLines: 1,
                      decoration: InputDecoration(
                        labelText: 'RT/RW',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                              16.0), // Tambahkan border radius di sini
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Masukkan RT/RW';
                        }
                        if (!value.contains("/")) {
                          return 'RT/RW tidak valid';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: c
                          .addressController, // Gunakan controller yang sudah dibuat
                      onChanged: (value) => c.address.value = value,
                      maxLines: 3,
                      decoration: InputDecoration(
                        labelText: 'Alamat',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                              16.0), // Tambahkan border radius di sini
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Masukkan Alamat';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: c
                          .phoneController, // Gunakan controller yang sudah dibuat
                      onChanged: (value) => c.phone.value = value,
                      maxLines: 1,
                      decoration: InputDecoration(
                        labelText: 'No Telp',
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                              16.0), // Tambahkan border radius di sini
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Masukkan No Telepon';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    // Tombol
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SizedBox(
                            height: 50,
                            child: ElevatedButton(
                              onPressed: c.cancel,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: GRAY2,
                              ),
                              child: const Text(
                                'Batal',
                                style: TextStyle(fontSize: 16),
                              ),
                            )),
                        const SizedBox(
                          width: 16,
                        ),
                        SizedBox(
                            height: 50,
                            child: ElevatedButton(
                              onPressed: c.submit,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: MAIN_COLOR,
                              ),
                              child: const Text(
                                'Kirim',
                                style: TextStyle(fontSize: 16, color: WHITE),
                              ),
                            )),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        )));
  }
}
