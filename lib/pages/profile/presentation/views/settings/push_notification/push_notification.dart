import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_setting_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';

class PushNotification extends GetView<ProfileSettingController> {
  const PushNotification({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'label.pushNotification'.tr),
      body: Container(
        margin: const EdgeInsets.only(top: 5),
        child: ListTile(
          title: Text(
            'App Notifications',
            style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Obx(
                () => Switch(
                  onChanged: controller.isLoadingToggleNotification.isFalse
                      ? (_) => controller.switchingPushNotification()
                      : null,
                  value: controller.isSwitchNotification.isTrue,
                  activeTrackColor: GicColors.black5,
                  activeColor: GicColors.orange1,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
