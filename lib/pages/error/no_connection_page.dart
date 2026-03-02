import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';

class NoConnectionPage extends StatelessWidget {
  const NoConnectionPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const DefaultImageAsset(asset: Assets.panaIllustNoConnection),
            Text(
              'error.noConnectionTitle'.tr,
              textAlign: TextAlign.center,
              style: GicTextStyle.h6.copyWith(color: GicColors.black),
            ),
            Text(
              'error.noConnectionBody'.tr,
              textAlign: TextAlign.center,
              style: GicTextStyle.label.copyWith(color: GicColors.black2),
            ).marginOnly(top: 8, bottom: 16),
            TextButton(
              onPressed: () async {
                final connStatus = await Connectivity().checkConnectivity();
                if (connStatus != ConnectivityResult.none) {
                  Get.back();
                }
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(Assets.refresh),
                  const SizedBox(width: 12),
                  Text(
                    'error.noConnectionRefreshBtn'.tr,
                    style: GicTextStyle.h5.copyWith(color: GicColors.orange1),
                  ),
                ],
              ),
            ),
          ],
        ).paddingSymmetric(horizontal: 42),
      ),
    );
  }
}
