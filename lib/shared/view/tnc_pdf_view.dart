import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class TncPdfView extends StatelessWidget {
  final String title;
  final String subtitle;
  final String url;

  const TncPdfView({
    Key? key,
    required this.title,
     this.subtitle = 'Term & Condition',
    required this.url,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: title),
      body: Stack(
        children: [
          Container(color: Colors.grey[800]),
          Container(
            height: 50,
            color: Colors.grey[900],
            child: ListTile(
              title: Text(
                subtitle,
                style: GicTextStyle.body2.copyWith(color: GicColors.white),
              ),
            ),
          ),
          Center(
            child: SfPdfViewer.network(url),
          ).marginOnly(top: 55, right: 30, left: 30, bottom: 10)
        ],
      ).marginAll(16),
    );
  }
}
