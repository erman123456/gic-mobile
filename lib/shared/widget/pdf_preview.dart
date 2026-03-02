import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

class PdfPreview extends GetView<MyController> {
  final String title;
  final String filePath;
  final String fileNameDownload;
  final double height;

  const PdfPreview({
    Key? key,
    required this.title,
    required this.filePath,
    this.height = 431,
    this.fileNameDownload = 'Legal Form.pdf',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(MyController());
    return SizedBox(
      height: height,
      child: Stack(
        children: [
          Container(color: Colors.grey[800]),
          Container(
            height: 50,
            color: Colors.grey[900],
            child: ListTile(
              title: Text(
                title,
                style: GicTextStyle.body2.copyWith(color: GicColors.white),
              ),
            ),
          ),
          Center(
            child: SfPdfViewer.network(filePath, headers: {
              HttpHeaders.authorizationHeader: controller.authToken.value
            }),
          ).marginOnly(top: 55, right: 30, left: 30, bottom: 10)
        ],
      ),
    );
  }
}

class MyController extends GetxController {
  final authToken = ''.obs;

  @override
  void onInit() {
    final authTokenService = Get.find<AuthTokenService>();
    if (!authTokenService.isAuthenticated.value) {
      return;
    }
    authToken.value = "Bearer ${authTokenService.accessToken}";
    super.onInit();
  }

  final Dio _dio = Dio();

  final progress = '0'.obs;

  final isDownloaded = false.obs;

  final savePath = ''.obs;

  final downloading = false.obs;

  // downloading logic is handled by this method
  Future<void> downloadFile(String uri, String fileNameDownload) async {
    warningSnackbar('pdf.isLoading'.tr);
    downloading.value = true;
    savePath.value = await getFilePath(fileNameDownload);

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
  Future<String> getFilePath(String uniqueFileNameDownload) async {
    final Directory? dir = await getExternalStorageDirectory();
    return '${dir!.path}/$uniqueFileNameDownload';
  }
}
