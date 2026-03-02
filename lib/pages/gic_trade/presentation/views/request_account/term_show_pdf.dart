import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:path_provider/path_provider.dart';

class TermShowPdf extends GetView<TermShowPdfController> {
  const TermShowPdf({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(TermShowPdfController());
    return Scaffold(
      appBar: DefaultAppBar(title: Get.arguments['title'].toString()),
      body: Stack(
        children: [
          Container(color: Colors.grey[800]),
          Container(
            height: 50,
            color: Colors.grey[900],
            child: ListTile(
              title: Text(
                Get.arguments['subTitle'],
                style: GicTextStyle.body2.copyWith(color: GicColors.white),
              ),
              trailing: GestureDetector(
                onTap: () => controller.downloadFile(
                    Get.arguments['filePath'].toString(),
                    '${Get.arguments['title'].toString()}.pdf'),
                child: SvgPicture.asset(
                  Assets.lIconlyDownload1,
                  colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
              ),
            ),
          ),
          Center(
            child: SfPdfViewer.network(Get.arguments['filePath'].toString()),
          ).marginOnly(top: 55, right: 30, left: 30, bottom: 10)
        ],
      ).marginAll(16),
    );
  }
}

class TermShowPdfController extends GetxController {
  final Dio _dio = Dio();

  final progress = '0'.obs;

  final isDownloaded = false.obs;

  final savePath = ''.obs;

  final downloading = false.obs;

  // downloading logic is handled by this method
  Future<void> downloadFile(String uri, String fileName) async {
    warningSnackbar('pdf.isLoading'.tr);
    downloading.value = true;
    savePath.value = await getFilePath(fileName);
    _dio.download(
      uri,
      savePath.value,
      onReceiveProgress: (rcv, total) {
        progress.value = ((rcv / total) * 100).toStringAsFixed(0);
        if (progress.value == '100') {
          isDownloaded.value = true;
        } else if (double.parse(progress.value) < 100) {}
      },
    ).then((_) {
      if (progress.value == '100') {
        isDownloaded.value = true;
      }
      // if success
      // OpenFile.open(savePath.value);
      downloading.value = false;
    });
  }

// GET FILE PATH
  Future<String> getFilePath(String uniqueFileName) async {
    final Directory? dir = await getExternalStorageDirectory();
    return '${dir!.path}/$uniqueFileName';
  }
}
