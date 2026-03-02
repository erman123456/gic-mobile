import 'package:flutter/material.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_html_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class SettingHtmlView extends StatelessWidget {
  final String title;
  final String htmlData;
  const SettingHtmlView({
    required this.title,
    required this.htmlData,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: title),
      body: DefaultHtmlWidget(
        htmlData: htmlData,
      ).padding(all: 16).scrollable().safeArea(),
    );
  }
}
