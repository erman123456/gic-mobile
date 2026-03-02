import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_setting_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';

class ProfileSetting extends GetView<ProfileSettingController> {
  const ProfileSetting({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'profile.setting'.tr),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DefaultMenuItem(
            titleText: 'label.listBankAccount'.tr,
            onTap: () => controller.onTapListSettingAccount(),
          ),
          Visibility(
            visible: Platform.isAndroid,
            child: DefaultMenuItem(
              titleText: 'profile.sosmedAccount'.tr,
              onTap: () => controller.onTapSocialMediaLink(),
            ),
          ),
          DefaultMenuItem(
            titleText: 'label.pushNotification'.tr,
            onTap: () => controller.onTapPushNotification(),
          ),
          Obx(
            () => DefaultMenuItem(
              titleText: 'label.language'.tr,
              onTap: () => controller.onTapLanguage(),
              trailingText: controller.languageSelected.value.toString(),
              trailingTextColor: GicColors.black2,
            ),
          ),
          Obx(
            () => DefaultMenuItem(
              titleText: 'label.currency'.tr,
              onTap: () => controller.onTapCurrency(),
              trailingText: controller.currencySelected.value.toString(),
              trailingTextColor: GicColors.black2,
            ),
          ),
        ],
      ),
    );
  }
}
