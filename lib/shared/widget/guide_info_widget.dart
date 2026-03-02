import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class GuideInfoWidget extends StatelessWidget {
  final String? guideInfo;

  const GuideInfoWidget({
    Key? key,
    required this.guideInfo,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'withdraw.info.title'.tr,
          style: GicTextStyle.h6,
        ),
        const SizedBox(height: 4),
        guideInfo == null
            ? const CircularProgressIndicator().center()
            : Html(
                data: guideInfo.toString(),
                onLinkTap: (url, _, __, ___) {
                  if (url != null) {
                    Utils.openUrl(url);
                  }
                },
              ),
      ],
    );
  }
}
