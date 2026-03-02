import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/biometric_services.dart';
import 'package:gic_mobile/shared/internal_package/pin_keyboard.dart';
import 'package:gic_mobile/shared/widget/pin_field.dart';
import 'package:gic_mobile/shared/widget/stateful_wrapper.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:styled_widget/styled_widget.dart';

class VerifyPinView extends StatelessWidget {
  final bool canPopRoute;
  final Function(String pin)? onConfirm;
  final Function(bool isAuthenticated)? onBiometricAuthenticated;

  VerifyPinView({
    Key? key,
    this.canPopRoute = true,
    this.onConfirm,
    this.onBiometricAuthenticated,
  }) : super(key: key);

  final pinCtrl = TextEditingController();
  final isDisableInputPin = false.obs;

  final box = Hive.box('gic');

  bool isBiometricActive() =>
      box.get(PrefKey.isBiometricsActive) ?? false;

  Future<void> checkBiometric() async {
    if (!isBiometricActive()) {
      return;
    }

    final authenticated = await BiometricServices.authenticate();
    onBiometricAuthenticated?.call(authenticated);

    if (authenticated) {
      // close pin page
      Get.back();
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => canPopRoute,
      child: StatefulWrapper(
        onInit: () => checkBiometric(),
        onDispose: () => isDisableInputPin.close(),
        child: Scaffold(
          body: _buildBody(),
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'pin.title'.tr,
          style: GicTextStyle.h4.copyWith(color: GicColors.black),
        ).alignment(Alignment.center).paddingOnly(bottom: 12),
        PinField(
          enabled: false,
          controllerName: pinCtrl,
          autoDisposeControllers: false,
        ).padding(horizontal: 18, bottom: 16, top: 12),
        Obx(
          () => PinKeyboard(
            length: 6,
            textColor: GicColors.black1,
            space: 84,
            isInputDisabled: isDisableInputPin.value,
            iconBackspace: SvgPicture.asset(
              Assets.lIconlyArrowLeft,
              colorFilter: const ColorFilter.mode(GicColors.black1, BlendMode.srcIn),
            ),
            onConfirm: (value) async {
              isDisableInputPin.value = true;
              onConfirm?.call(value);
              // turn off disable klo belum confirm
              // isDisableInputPin.value = isConfirmed ?? false;

              // close pin page
              Get.back();
            },
            onChange: (value) {
              pinCtrl.text = value;
            },
            enableBiometric: isBiometricActive(),
            onBiometric: () => checkBiometric(),
            iconBiometricColor: Colors.black,
          ),
        ),
      ],
    );
  }
}
