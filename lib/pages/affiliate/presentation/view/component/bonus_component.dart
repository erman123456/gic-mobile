import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/academy/presentation/view/shimmer/shimmer_list.dart';
import 'package:gic_mobile/pages/affiliate/presentation/controllers/affiliate_controller.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:styled_widget/styled_widget.dart';

class BonusComponent extends GetView<AffiliateController> {
  const BonusComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    AnalyticsHandler.logEvent(name: 'trc_gic_affiliate_bonus');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'affiliate.bonus.title'.tr,
          style: GicTextStyle.h5.copyWith(color: GicColors.black1),
        ).marginOnly(bottom: 17),
        Obx(
          () => _cardTotalIncome(),
        ),
        Obx(
          () {
            final lists = controller.listRankBonus;
            if (controller.isShimmer.value) {
              return const ShimmerList().marginOnly(left: 16, top: 8);
            }
            return ListView.builder(
              physics: const ClampingScrollPhysics(),
              shrinkWrap: true,
              itemCount: lists.length,
              itemBuilder: (context, index) {
                final currItem = lists[index];
                final lastWeek = currItem['lastWeek'];
                final lastMonth = currItem['lastMonth'];
                final allTime = currItem['allTime'];
                final title = currItem['title'];
                final no = currItem['no'];
                return listsCard(no, title, lastWeek, lastMonth, allTime);
              },
            ).marginOnly(top: 8);
          },
        ),
      ],
    );
  }

  Widget _cardTotalIncome() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'label.lastWeekIncome'.tr,
              style: GicTextStyle.caption2.copyWith(color: GicColors.white),
            ),
            controller.isShimmer.value
                ? const DefaultShimmer(
                    height: 10,
                    width: 50,
                  ).marginOnly(bottom: 14, top: 5)
                : Text(
                    '${controller.lastWeekTotal.value.toPriceFormat()} GICT',
                    style: GicTextStyle.h6.copyWith(color: GicColors.white),
                  ).marginOnly(bottom: 14),
            Text(
              'label.allTimeIncome'.tr,
              style: GicTextStyle.caption2.copyWith(color: GicColors.white),
            ),
            controller.isShimmer.value
                ? const DefaultShimmer(height: 10, width: 50)
                    .marginOnly(bottom: 24, top: 5)
                : Text(
                    '${controller.allTimeTotal.value.toPriceFormat()} GICT',
                    style: GicTextStyle.h5.copyWith(color: GicColors.white),
                  ),
          ],
        ).expanded(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'label.lastMonthIncome'.tr,
              style: GicTextStyle.caption2.copyWith(color: GicColors.white),
            ),
            controller.isShimmer.value
                ? const DefaultShimmer(height: 10, width: 50).marginOnly(top: 5)
                : Text(
                    '${controller.lastMonthTotal.value.toPriceFormat()} GICT',
                    style: GicTextStyle.h6.copyWith(color: GicColors.white),
                  ),
          ],
        ).expanded(),
      ],
    ).padding(top: 16, left: 18, bottom: 24).card(
          color: GicColors.blue2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        );
  }

  Widget listsCard(
      int no, String title, double lastWeek, double lastMonth, double allTime) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GicTextStyle.h6.copyWith(color: GicColors.black1),
        ).marginOnly(top: 18, bottom: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(8.0),
          child: Container(
            color: GicColors.deepOrange,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'affiliate.bonus.section5'.tr,
                            style: GicTextStyle.body5
                                .copyWith(color: GicColors.black2),
                          ).marginOnly(top: 15, bottom: 3),
                          Text(
                            '= ${lastWeek.toPriceFormat()} GICT',
                            style: GicTextStyle.body4
                                .copyWith(color: GicColors.black1),
                          ),
                        ],
                      ),
                    ),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'affiliate.bonus.section6'.tr,
                            style: GicTextStyle.body5
                                .copyWith(color: GicColors.black2),
                          ).marginOnly(top: 15, bottom: 3),
                          Text(
                            '= ${lastMonth.toPriceFormat()} GICT',
                            style: GicTextStyle.body4
                                .copyWith(color: GicColors.black1),
                          ),
                        ],
                      ),
                    ),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'affiliate.bonus.section4'.tr,
                            style: GicTextStyle.body5
                                .copyWith(color: GicColors.black2),
                          ).marginOnly(top: 15, bottom: 3),
                          Text(
                            '= ${allTime.toPriceFormat()} GICT',
                            style: GicTextStyle.body4
                                .copyWith(color: GicColors.black1),
                          ),
                        ],
                      ),
                    ),
                  ],
                ).marginOnly(left: 16, right: 16),
                Center(
                  child: Text(
                    'label.viewDetail'.tr,
                    style: GicTextStyle.body5.copyWith(
                      color: GicColors.orange1,
                    ),
                  ),
                ).marginOnly(top: 15, bottom: 9).gestures(
                      onTap: () => controller.viewDetail(no, title),
                    ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
