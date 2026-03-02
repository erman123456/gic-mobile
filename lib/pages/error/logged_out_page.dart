import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';

class LoggedOutPage extends StatelessWidget {
  const LoggedOutPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const DefaultImageAsset(asset: Assets.panaIllustNoConnection),
          Text(
            'error.loggedOutTitle'.tr,
            textAlign: TextAlign.center,
            style: GicTextStyle.h6.copyWith(color: GicColors.black),
          ),
          Text(
            'error.loggedOutBody'.tr,
            textAlign: TextAlign.center,
            style: GicTextStyle.label.copyWith(color: GicColors.black2),
          ).marginOnly(top: 8, bottom: 16),
          TextButton(
            onPressed: () => Get.back(),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(Assets.refresh),
                const SizedBox(width: 12),
                Text(
                  'error.backToHomeBtn'.tr,
                  style: GicTextStyle.h5.copyWith(color: GicColors.orange1),
                ),
              ],
            ),
          ),
        ],
      ).paddingSymmetric(horizontal: 42),
    );
  }
}
