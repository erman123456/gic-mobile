import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/pin/presentation/controllers/pin_configure_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/pin_field.dart';
import 'package:styled_widget/styled_widget.dart';

class PinSetView extends GetView<PinConfigureController> {
  const PinSetView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'profile.setPin'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Obx(
      () {
        final isOnSetPin = controller.pinTemp.value.isEmpty;

        final title = isOnSetPin
            ? 'profile.setPin.title'.tr
            : 'profile.confirmPin.title'.tr;

        final subtitle = isOnSetPin
            ? 'profile.setPin.subtitle'.tr
            : 'profile.confirmPin.subtitle'.tr;

        return Column(
          children: [
            Text(
              title,
              style: GicTextStyle.h4.copyWith(color: GicColors.black),
            ).alignment(Alignment.centerLeft).marginOnly(top: 16),
            Text(
              subtitle,
              style: GicTextStyle.label.copyWith(
                color: GicColors.black2,
              ),
            ).alignment(Alignment.centerLeft).padding(top: 12, bottom: 32),
            PinField(
              controllerName: controller.pinCtrl,
              autoDisposeControllers: false,
              onComplete: (value) {
                if (isOnSetPin) {
                  controller.setPinBeforeConfirmation(value);
                  return;
                }
                controller.setPin(value);
              },
            )
          ],
        ).paddingSymmetric(horizontal: Dimens.horizontalPadding);
      },
    );
  }
}
