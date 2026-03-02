import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/pin/presentation/controllers/pin_configure_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';

class PinStatusView extends GetView<PinConfigureController> {
  const PinStatusView({Key? key}) : super(key: key);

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
        final isLoading = controller.isLoadingPinStatus.value;

        return DefaultMenuItem(
          titleText: 'label.pin'.tr,
          trailingWidget: Switch(
            onChanged: isLoading ? null : (_) => controller.changePinStatus(),
            value: controller.pinStatus.value,
          ),
          onTap: isLoading ? null : () => controller.changePinStatus(),
        );
      },
    );
  }
}
