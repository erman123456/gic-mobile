import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/follow_master_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_tooltip.dart';
import 'package:gic_mobile/shared/widget/tnc_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class BillView extends GetView<FollowMasterController> {
  const BillView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'socialTrade.totalFeeTitle'.tr),
      body: _buildBody(),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TncWidget(
            labels: [
              't&c.socialTrade1'.tr,
              ' ${'t&c.socialTrade2'.tr} ',
              'socialTrade.agreeTerms3'.tr
            ],
            onTaps: [null, () => controller.onTapSocialTradeTermShow(), null],
            isChecked: controller.checkBoxSocialTrade,
          ).padding(right: 16),
          TncWidget(
            labels: [
              't&c.onlineMarket1'.tr,
              ' ${'t&c.onlineMarket2'.tr} ',
              'socialTrade.agreeTerms3'.tr
            ],
            onTaps: [null, () => controller.onTapOnlineMarketTermShow(), null],
            isChecked: controller.checkBoxOnlineMarket,
          ).padding(top: 8, bottom: 16, right: 16),
          Obx(
            () => DefaultSubmitButton(
              label: 'btnPay'.tr,
              isLoading: controller.isLoadingSubmit.isTrue,
              onTap: controller.checkBoxSocialTrade.value && controller.checkBoxOnlineMarket.value
                  ? () => controller.paySubscriptionFee()
                  : null,
            ),
          ).width(double.infinity),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        _masterAccDetail(),
        Obx(() {
          final followBill = controller.followBill.value;
          if (followBill == null) {
            return const DefaultShimmer(height: 64);
          }

          final listItem = followBill.fees
              .map(
                (e) => _priceItem(
                  item: e.name,
                  price: e.value,
                ),
              )
              .toList();

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: listItem,
          );
        }).padding(vertical: 8),
        const SizedBox(height: 12),
        Obx(
          () {
            final followBill = controller.followBill.value;
            if (followBill == null) {
              return const DefaultShimmer(height: 64);
            }

            return _priceItem(
              item: 'Total',
              price: followBill.total,
              isTotal: true,
            );
          },
        ),
      ],
    ).padding(
        horizontal: Dimens.horizontalPadding, vertical: Dimens.verticalPadding);
  }

  Widget _masterAccDetail() {
    return Obx(() {
      final masterData = controller.masterDetail.value;

      if (masterData == null) {
        return const DefaultShimmer(height: 24, width: 128)
            .alignment(Alignment.centerLeft);
      }

      Widget dataField({
        required String label,
        required String value,
        String? tooltipMessage,
      }) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              label,
              style: GicTextStyle.caption2.copyWith(color: GicColors.black2),
            ).padding(vertical: 2),
            const SizedBox(width: 4),
            Text(value, style: GicTextStyle.caption2).padding(vertical: 2),
            Visibility(
              visible: tooltipMessage != null,
              child: DefaultTooltip(
                message: tooltipMessage ?? '',
                child: SvgPicture.asset(
                  Assets.lIconlyDangerCircle,
                  width: 8,
                  height: 8,
                  colorFilter: const ColorFilter.mode(GicColors.black2, BlendMode.srcIn),
                ).padding(all: 4).ripple(),
              ),
            ),
          ],
        );
      }

      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          DefaultImageNetwork(
            imageUrl: masterData.baseData.image,
            width: 34,
            height: 34,
            fit: BoxFit.cover,
          ).clipRRect(all: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                [
                  Text(
                    masterData.baseData.accountName,
                    style: GicTextStyle.caption1
                        .copyWith(fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 4),
                  Visibility(
                    visible: masterData.baseData.isVerified,
                    child: SvgPicture.asset(
                      Assets.blueCheck,
                      width: 12,
                      height: 12,
                    ),
                  ),
                ].toRow(),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 12,
                  children: [
                    dataField(
                      label: 'Server',
                      value: masterData.baseData.serverName,
                    ),
                    dataField(
                      label: 'socialTrade.feeType'.tr,
                      value: masterData.baseData.followFeeType.name,
                      tooltipMessage: masterData.baseData.followFeeType.id == 1
                          ? 'socialTrade.monthlyFee.info'.tr
                          : 'socialTrade.profitSharing.info'.tr,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    })
        .padding(horizontal: 16, vertical: 8)
        .decorated(
          color: GicColors.black5,
          borderRadius: BorderRadius.circular(8),
        )
        .padding(vertical: 8);
  }

  Widget _priceItem(
      {String item = '', String price = '0', bool isTotal = false}) {
    return ListTile(
      title: Text(item, style: GicTextStyle.body2),
      trailing: Text(
        price,
        style: GicTextStyle.body2.copyWith(
          color: isTotal ? GicColors.orange1 : null,
        ),
        textAlign: TextAlign.end,
      ),
      visualDensity: VisualDensity.compact,
      dense: true,
    ).backgroundColor(GicColors.black5);
  }
}
