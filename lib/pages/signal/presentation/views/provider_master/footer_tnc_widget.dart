import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:gic_mobile/shared/widget/tnc_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class FooterTncWidget extends StatelessWidget {
  final VoidCallback onTap;

  const FooterTncWidget({required this.onTap, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TncWidget(
      labels: [
        'signal.tnc'.tr,
        ' ${'gicTrade.agreeTerms2'.tr} ',
        'gicTrade.agreeTerms3'.tr,
      ],
      onTaps: [null, onTap, null],
    ).padding(horizontal: 16);
  }
}
