import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

class KycBeingVerfiedView extends StatelessWidget {
  const KycBeingVerfiedView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        body: _buildBody(),
        bottomNavigationBar: DefaultSubmitButton(
          label: 'error.404HomeBtn'.tr,
          onTap: () => Utils.getBackToMain(thenToHome: true),
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const DefaultImageAsset(
            asset: Assets.panaIllustChecklist,
            width: 244,
            height: 244,
          ),
          Text(
            'profile.identityVerify.success.title'.tr,
            textAlign: TextAlign.center,
            style: GicTextStyle.h6.copyWith(color: GicColors.black),
          ).padding(top: 26, bottom: 12, horizontal: 32),
          Text(
            'profile.identityVerify.success.subtitle'.tr,
            textAlign: TextAlign.center,
            style: GicTextStyle.label.copyWith(color: GicColors.black2),
          ).padding(horizontal: 36),
        ],
      ),
    );
  }
}
