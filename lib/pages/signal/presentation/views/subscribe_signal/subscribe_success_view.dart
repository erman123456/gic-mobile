import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_detail_controller.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/signal_controller.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/subscribe_controller.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

class SubscribeSuccessView extends GetView<SubscribeController> {
  const SubscribeSuccessView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        body: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const DefaultImageAsset(asset: Assets.panaIllustChecklist, height: 218)
                    .constrained()
                    .alignment(Alignment.center),
                Text('socialTrade.followSuccess'.tr, style: GicTextStyle.h6),
                Obx(
                  () => Text(
                    controller.providerName.value,
                    style: GicTextStyle.h5,
                  ),
                ),
              ],
            ),
          ],
        ),
        bottomNavigationBar: DefaultSubmitButton(
          label: 'signal.viewSignal'.tr,
          onTap: () {
            Utils.isControllerRegisteredThen<SignalController>(
              (ctrl) => ctrl.followedProviderHelper.refresh()
            );

            Utils.isControllerRegisteredThen<ProviderDetailController>(
              (ctrl) => ctrl.refreshAllData(),
            );

            Get.back();
          },
        ),
      ),
    );
  }
}
