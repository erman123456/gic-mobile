import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const DefaultImageAsset(asset: Assets.panaIllust404),
          Text(
            'error.404Title'.tr,
            textAlign: TextAlign.center,
            style: GicTextStyle.h6.copyWith(color: GicColors.black),
          ),
          Text(
            'error.404Body'.tr,
            textAlign: TextAlign.center,
            style: GicTextStyle.label.copyWith(color: GicColors.black2),
          ).marginOnly(top: 8, bottom: 16),
          TextButton(
            onPressed: () => Utils.getBackToMain(thenToHome: true),
            child: Text(
              'error.404HomeBtn'.tr,
              style: GicTextStyle.h5.copyWith(color: GicColors.orange1),
            ),
          ),
        ],
      ).paddingSymmetric(horizontal: 42),
    );
  }
}
