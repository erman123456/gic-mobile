import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/payment_controller.dart';
import 'package:gic_mobile/shared/widget/default_button_with_icon.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:lottie/lottie.dart';
import 'package:styled_widget/styled_widget.dart';

// TODO: need refactor
class SuccessView extends GetView<PaymentController> {
  const SuccessView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() => controller.isAnimation.value ? animation() : main());
  }

  Widget main() {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        appBar: DefaultAppBar(
          title: 'gicVerse.successView.title'.tr,
          hideBackButton: true,
        ),
        body: Obx(
          () => controller.isAnimation.value ? animation() : _buildBody(),
        ),
        bottomNavigationBar: Obx(
          () => DefaultButtonWithIcon(
            svgAssets: Assets.lIconlyShow,
            label: 'Open Gacha'.tr,
            isLoading: controller.isLoadingOpenGacha.isTrue,
            onTap: () => controller.onTapOpenGacha(),
          ),
        ).padding(bottom: 8),
      ),
    );
  }

  Widget _buildBody() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const DefaultImageAsset(
            asset: Assets.panaIllustStartupLife,
            width: 244,
            height: 244,
          ),
          Text(
            'gicVerse.successView.description1'.tr,
            textAlign: TextAlign.center,
            style: GicTextStyle.h6,
          ).padding(top: 26, horizontal: 32),
          Text(
            'gicVerse.successView.description2'.tr,
            textAlign: TextAlign.center,
            style: GicTextStyle.h6,
          ).padding(horizontal: 32),
        ],
      ),
    );
  }

  Widget animation() {
    return Lottie.asset(Assets.openGachaAnimation, repeat: false);
  }
}
