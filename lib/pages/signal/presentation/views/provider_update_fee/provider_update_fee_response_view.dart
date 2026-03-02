import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_update_fee_response_controller.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

class ProviderUpdateFeeResponseView
    extends GetView<ProviderUpdateFeeResponseController> {
  const ProviderUpdateFeeResponseView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: "socialTrade.feeUpdate.title".tr),
      body: buildBody().padding(horizontal: 16),
      bottomNavigationBar: bottomNavigation(),
    );
  }

  Widget buildBody() {
    return Obx(
      () {
        final currItem = controller.changeFeeNotification.value;
        if (currItem == null) {
          return const CircularProgressIndicator().center();
        }
        return Column(
          children: [
            const SizedBox(height: 24),
            const DefaultImageAsset(
              asset: Assets.panaIllustSubscriber,
              width: 210,
              height: 140,
            ),
            const SizedBox(height: 24),
            Text(
              'signal.providerUpdate.title'.tr,
              style: GicTextStyle.body2,
            ),
            const SizedBox(height: 20),
            Text(
              'signal.providerUpdate.subTitle'.tr,
              textAlign: TextAlign.center,
              style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
            ),
            const SizedBox(height: 44),
            _rowText(name: 'label.monthlyFee'.tr, value: currItem.providerName),
            const SizedBox(height: 16),
            _rowText(
              name: 'signal.subscribeFee'.tr,
              value: '${currItem.subscribeFee} GICT',
            ),
          ],
        );
      },
    );
  }

  Widget _rowText({required String name, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          name,
          style: GicTextStyle.body2.copyWith(color: GicColors.black2),
        ),
        Text(
          value,
          style: GicTextStyle.h6.copyWith(color: GicColors.black2),
        ),
      ],
    ).padding(horizontal: 15);
  }

  Widget bottomNavigation() {
    return Obx(
      () => Visibility(
        visible: controller.hasRespond.isFalse,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            DefaultSubmitButton(
              label: 'btnUnsubscribe'.tr,
              onTap: () => controller.onTapUnsubscribe(),
              noPadding: true,
              isOutlineButton: false,
            ),
            const SizedBox(height: 12),
            DefaultSubmitButton(
              label: 'Subscribe',
              onTap: () => SignalRoutes.goToSubscribeProviderUpdate(
                controller.postId.value,
                controller.providerId.value,
              ),
              noPadding: true,
            ),
            const SizedBox(height: 24),
          ],
        ).padding(horizontal: 16).safeArea(),
      ),
    );
  }
}
