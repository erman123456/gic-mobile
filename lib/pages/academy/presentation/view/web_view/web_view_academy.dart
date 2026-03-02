import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/shared/widget/default_webview.dart';

class WebViewAcademy extends StatelessWidget {
  const WebViewAcademy({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultWebview(
      title: Get.arguments['title'].toString(),
      url: Get.arguments['initialUrl'].toString(),
      isJavascriptUnrestricted: true,
    );
  }
}
