import 'package:amore_hris_android/configs/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfController extends GetxController {
  final GlobalKey<SfPdfViewerState> pdfViewerKey = GlobalKey();
  var isLoading = true.obs;
  late String pdfUrl; // URL yang diterima dari Get.arguments
  var pdfName = ''.obs;

  @override
  void onInit() {
    super.onInit();
    pdfUrl = Get.arguments['url'] ?? ''; // Ambil URL dari arguments
    pdfName.value = Get.arguments['name'] ?? '';
  }

  void openDownload() {
    openUrl(pdfUrl);
  }

  void onDocumentLoaded() {
    //isLoading.value = false;
  }

  void onDocumentLoadFailed(String error) {
    //isLoading.value = false;
    // Get.snackbar("Error", "Failed to load PDF: $error");
  }
}
