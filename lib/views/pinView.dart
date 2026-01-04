import 'package:amore_hris_android/components/component.dart';
import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:amore_hris_android/configs/helper.dart';
import 'package:amore_hris_android/controllers/pinController.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

import 'package:loading_overlay/loading_overlay.dart';

class PinView extends GetView<PinController> {
  const PinView({super.key});

  @override
  Widget build(BuildContext context) {
    var c = controller;

    return Obx(() => LoadingOverlay(
          opacity: 0.5,
          color: GRAY2,
          isLoading: c.oLoading.value,
          progressIndicator: overlayLoading(text: "Harap Tunggu.."),
          child: Scaffold(
              extendBodyBehindAppBar: true,
              appBar: AppBar(
                automaticallyImplyLeading: false,
                systemOverlayStyle: SystemUiOverlayStyle.dark,
                backgroundColor: Colors.transparent,
                elevation: 0,
                surfaceTintColor: Colors.white,
              ),
              body: Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(
                        height: 200,
                      ),
                      Image.asset('images/amore.png', height: 150),
                      const SizedBox(height: 32),
                      Text(
                        c.displayMessage.value,
                        style: const TextStyle(fontSize: 20),
                      ),
                      const SizedBox(height: 20),
                      Pinput(
                        controller: c.pinController,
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
                                  bottom:
                                      BorderSide(width: 2, color: MAIN_COLOR),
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
                        onChanged: (val) => {
                          if (val.length < 4) {c.isError(false)}
                        },
                        onCompleted: (pin) {
                          //showToast(c.displayMessage.value);
                          if (c.hasSet.value) {
                            c.validatePin(pin);
                          } else {
                            if (c.displayMessage.value == "Masukkan Pin Baru") {
                              c.nPin(pin);
                              c.pinController.clear();
                              c.displayMessage.value =
                                  'Konfirmasi Pin Baru Anda';
                            } else if (c.displayMessage.value ==
                                'Konfirmasi Pin Baru Anda') {
                              if (c.nPin.value == pin) {
                                c.newPin(pin);
                              } else {
                                showToast("PIN Tidak cocok");
                                c.displayMessage.value = "Masukkan Pin Baru";
                                c.pinController.clear();
                              }
                            }
                          }
                        },
                      ),
                      const SizedBox(height: 30),
                      if (c.isError.value)
                        const Text(
                          'PIN Salah',
                          style: TextStyle(color: Colors.red),
                        ),
                      if (c.isLoading.value) const CircularProgressIndicator(),
                      const SizedBox(
                        height: 200,
                      ),
                      RichText(
                        text: TextSpan(
                          text: 'Lupa PIN? ', // Teks awal dengan warna hitam
                          style: const TextStyle(color: GRAY9),
                          children: [
                            TextSpan(
                              text: 'Reset', // Teks yang ingin diwarnai biru
                              style: const TextStyle(color: BLUE6),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  c.showPasswordDialog();
                                },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              )),
        ));
  }
}
