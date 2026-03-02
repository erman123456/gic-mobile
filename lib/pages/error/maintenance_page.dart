import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';

class MaintenancePage extends StatelessWidget {
  const MaintenancePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        body: _buildBody(),
        bottomNavigationBar: DefaultSubmitButton(
          onTap: () => exit(0),
          label: 'btnExit'.tr,
        ).paddingSymmetric(horizontal: 16, vertical: 16),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const DefaultImageAsset(asset: Assets.panaIllustMaintenance),
        Text(
          'error.maintenance.title'.tr,
          textAlign: TextAlign.center,
          style: GicTextStyle.h6.copyWith(color: GicColors.black),
        ),
        Text(
          'error.maintenance.body'.tr,
          textAlign: TextAlign.center,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ).marginOnly(top: 8, bottom: 16),
      ],
    ).paddingSymmetric(horizontal: 42);
  }
}
