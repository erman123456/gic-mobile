import 'package:flutter/material.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/pdf_preview.dart';
import 'package:get/get.dart';

class AffiliatePdf extends StatelessWidget {
  const AffiliatePdf({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final title = Get.arguments['title'];
    return Scaffold(
      appBar: DefaultAppBar(title: title),
      body: PdfPreview(
        title: 'Detail Bonus Affiliate $title',
        height: 5000,
        fileNameDownload: Get.arguments['title'],
        filePath: Get.arguments['filePath'],
      ).marginAll(16),
    );
  }
}
