import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

// ignore: non_constant_identifier_names
Widget LoadButton(
    {Function()? onTap,
    String text = "",
    double height = 60,
    double width = double.infinity,
    bool loading = false}) {
  return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: MAIN_COLOR,
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          textStyle: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        child: loading
            ? const SpinKitThreeBounce(
                size: 24,
                color: WHITE,
              )
            : Text(
                text,
                style: const TextStyle(color: WHITE),
              ),
      ));
}

Widget overlayLoading({required String text}) {
  return Container(
      decoration: const BoxDecoration(
          color: WHITE, borderRadius: BorderRadius.all(Radius.circular(8))),
      height: 100,
      width: 250,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                color: GRAY4,
              )),
          const SizedBox(
            width: 16,
          ),
          Text(
            text,
            style: const TextStyle(
                fontSize: 16,
                decoration: TextDecoration.none,
                color: GRAY4,
                fontFamily: 'web'),
          )
        ],
      ));
}

// ignore: non_constant_identifier_names
Widget StatusBox(String status) {
  var bg = RED2;
  var fg = RED6;

  if (status == "Disetujui") {
    bg = GREEN2;
    fg = GREEN6;
  }

  if (status == "Menunggu Persetujuan") {
    bg = YELLOW2;
    fg = YELLOW6;
  }

  return Container(
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
        color: bg, borderRadius: const BorderRadius.all(Radius.circular(8))),
    child: Text(
      status,
      style: TextStyle(color: fg, fontSize: 12),
    ),
  );
}
