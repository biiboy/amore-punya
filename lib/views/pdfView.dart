import 'package:amore_hris_android/configs/color.config.dart';
import 'package:amore_hris_android/controllers/pdfController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfView extends StatelessWidget {
  final PdfController controller = Get.put(PdfController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text(
            'Slip Gaji',
            style: TextStyle(fontSize: 14),
          ),
          Text(
            controller.pdfName.value,
            style: TextStyle(fontSize: 12),
          )
        ]),
        actions: [
          IconButton(
            icon: const Icon(Icons.download, color: GRAY9),
            onPressed: controller.openDownload,
          ),
        ],
      ),
      body: Stack(
        children: [
          SfPdfViewer.network(
            controller.pdfUrl,
            key: controller.pdfViewerKey,
            onDocumentLoaded: (details) => controller.onDocumentLoaded(),
            onDocumentLoadFailed: (details) =>
                controller.onDocumentLoadFailed(details.error),
          ),
        ],
      ),
    );
  }
}
