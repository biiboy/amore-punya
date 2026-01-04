import 'package:amore_hris_android/configs/constant.config.dart';
import 'package:flutter/material.dart';

InputDecoration formStyle({required String label, Widget? suffixIcon}) {
  return InputDecoration(
      focusColor: MAIN_COLOR,
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(
            color: MAIN_COLOR, width: 1.0), // Warna dan ketebalan border
      ),
      labelText: label,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      suffixIcon: suffixIcon);
}
