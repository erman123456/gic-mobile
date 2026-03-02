import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/response_update_fee_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_button.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:styled_widget/styled_widget.dart';

class ResponseUpdateFee extends GetView<ResponseUpdateFeeController> {
  const ResponseUpdateFee({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: 'notification.followFee.head'.tr,
      ),
      bottomSheet: Obx(() {
        return Visibility(
          visible: !(controller.detailData.value?.hasRespond ?? false),
          child: _bottomSheet(),
        );
      }).safeArea(),
      body: Obx(
        () => _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    final currData = controller.detailData.value;
    final from = currData?.from;
    final to = currData?.to;
    final master = currData?.master;
    // final feeType = currData?.feeType;
    final feeValue = currData?.feeValue;

    return [
      const DefaultImageAsset(
        asset: Assets.panaIllustConsulting,
        boxFit: BoxFit.fitWidth,
      ).padding(top: 25),
      Text(
        'notification.followFee.title'.tr,
        style: GicTextStyle.body2,
      ).padding(top: 26, bottom: 8),
      Visibility(
        visible: from != to,
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: 'notification.followFee.subtitle'.tr,
            style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
            children: [
              TextSpan(
                text: ' $from ',
                style: GicTextStyle.h6Bold.copyWith(color: GicColors.black2),
              ),
              TextSpan(
                text: 'label.to'.tr,
                style: GicTextStyle.h6.copyWith(color: GicColors.black2),
              ),
              TextSpan(
                text: ' $to ',
                style: GicTextStyle.h6Bold.copyWith(color: GicColors.black2),
              ),
            ],
          ),
        ),
      ),
      Text(
        'notification.followFee.new.subtitle'.tr,
        style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
      ),
      const SizedBox(height: 42),
      [
        Text(
          'wallet.masterName'.tr,
          style: GicTextStyle.body2.copyWith(color: GicColors.black2),
        ),
        Text(
          '$master',
          style: GicTextStyle.h6.copyWith(color: GicColors.black2),
        ),
      ]
          .toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween)
          .padding(bottom: 16, horizontal: 16),
      [
        Text(
          'label.monthlyFee'.tr,
          style: GicTextStyle.body2.copyWith(color: GicColors.black2),
        ),
        Text(
          '$feeValue',
          style: GicTextStyle.h6.copyWith(color: GicColors.black2),
        ),
      ]
          .toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween)
          .padding(horizontal: 16)
    ].toColumn().padding(horizontal: 16);
  }

  Widget _bottomSheet() {
    return [
      DefaultButton(
        label: 'btnDisagree'.tr,
        onPressed: () => controller.disagreeNotification(),
        isActive: false,
      ).expanded(),
      const SizedBox().padding(horizontal: 5),
      DefaultButton(
        label: 'btnAgree'.tr,
        onPressed: () => controller.agreeNotification(),
        isActive: true,
      ).expanded(),
    ].toRow().padding(horizontal: 16, bottom: 30);
  }
}
