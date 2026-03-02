import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_security_controller.dart';
import 'package:gic_mobile/routes/route_group/profile_routes.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';

class ProfileSecurity extends GetView<ProfileSecurityController> {
  const ProfileSecurity({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'profile.security'.tr),
      body: Container(
        margin: const EdgeInsets.only(top: 5),
        child: Column(
          children: <Widget>[
            ListTile(
              title: Text(
                'label.pin'.tr,
                style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
              ),
              trailing: Obx(
                () {
                  return Text(
                    (controller.pinStatus.value ?? false)
                        ? 'profile.pinStatusTrue'.tr
                        : 'profile.pinStatusFalse'.tr,
                    style: GicTextStyle.caption1
                        .copyWith(color: GicColors.orange1),
                  );
                },
              ),
              onTap: () => controller.onTapPin(),
            ),
            const Divider(),
            Obx(
              () => DefaultMenuItem(
                titleText: 'label.smartLock'.tr,
                trailingWidget: Switch(
                  onChanged: (val) => controller.setBiometrics(val),
                  value: controller.isBiometricsActive.value,
                ),
              ),
            ),
            const Divider(),
            ListTile(
              title: Text(
                'label.device'.tr,
                style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
              ),
              trailing: const Icon(Icons.keyboard_arrow_right),
              onTap: () => ProfileRoutes.goToDevice(),
            ),
            const Divider(),
            ListTile(
              title: Text(
                'label.password'.tr,
                style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'label.change'.tr,
                    style:
                        GicTextStyle.caption1.copyWith(color: GicColors.black2),
                  ),
                  const Icon(Icons.keyboard_arrow_right),
                ],
              ),
              onTap: () => controller.onTapChangePassword(),
            ),
            const Divider(),
            ListTile(
              title: Text(
                'label.deleteAccount'.tr,
                style: GicTextStyle.caption1.copyWith(color: GicColors.red1),
              ),
              trailing: const Icon(Icons.keyboard_arrow_right),
              onTap: () => controller.onTapDeleteAccount(),
            ),
            const Divider(),
          ],
        ),
      ),
    );
  }
}
