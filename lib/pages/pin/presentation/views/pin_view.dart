import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/pin/presentation/controllers/pin_controller.dart';
import 'package:gic_mobile/shared/internal_package/pin_keyboard.dart';
import 'package:gic_mobile/shared/widget/pin_field.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:styled_widget/styled_widget.dart';

class PinView extends GetView<PinController> {
  const PinView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        SystemChannels.platform.invokeMethod('SystemNavigator.pop');
        return false;
      },
      child: Scaffold(body: _buildBody()),
    );
  }

  Widget _buildBody() {
    final box = Hive.box('gic');
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'pin.title'.tr,
          style: GicTextStyle.h4.copyWith(color: GicColors.black),
        ).alignment(Alignment.center).paddingOnly(bottom: 12),
        Text(
          'pin.subtitle'.tr,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ),
        TextButton(
          onPressed: () => controller.logoutAndGoToLogin(),
          child: Text('pin.btnLogin'.tr),
        ),
        PinField(
          enabled: false,
          controllerName: controller.pinCtrl,
          autoDisposeControllers: false,
        ).padding(horizontal: 18, bottom: 16, top: 12),
        Obx(
          () => PinKeyboard(
            length: 6,
            textColor: GicColors.black1,
            space: 84,
            isInputDisabled: controller.isDisableInputPin.value,
            iconBackspace: SvgPicture.asset(
              Assets.lIconlyArrowLeft,
              colorFilter:
                  const ColorFilter.mode(GicColors.black1, BlendMode.srcIn),
            ),
            onConfirm: (value) {
              controller.confirmPin(value);
            },
            onChange: (value) {
              controller.pinCtrl.text = value;
            },
            enableBiometric: box.get(PrefKey.isBiometricsActive) ?? false,
            onBiometric: () => controller.biometrics(),
            iconBiometricColor: Colors.black,
          ),
        ),
      ],
    );
  }
}
