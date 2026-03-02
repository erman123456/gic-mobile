import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/affiliate/presentation/controllers/component_affiliate_controller.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:styled_widget/styled_widget.dart';

class AffiliateComponent extends GetView<ComponentAffiliateController> {
  const AffiliateComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    AnalyticsHandler.logEvent(name: 'trc_gic_affiliate_afiliasi');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'btnAffiliate'.tr,
          style: GicTextStyle.h5.copyWith(color: GicColors.black1),
        ).marginOnly(bottom: 18),
        _cardHeaderAffiliate(),
        Obx(
          () => _cardBodyAffiliate(),
        ),
      ],
    );
  }

  Widget _cardHeaderAffiliate() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(5),
      child: Container(
        color: GicColors.blue2,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'affiliate.bar1'.tr,
              style: GicTextStyle.label.copyWith(color: GicColors.white),
            ),
            Text(
              'Total Downline'.tr,
              style: GicTextStyle.label.copyWith(color: GicColors.white),
            ),
            Text(
              'affiliate.bar2'.tr,
              style: GicTextStyle.label.copyWith(color: GicColors.white),
            ),
          ],
        ).marginAll(16),
      ),
    );
  }

  Widget _cardBodyAffiliate() {
    final lists = controller.levelAffiliate.value;
    if (controller.isShimmer.value) {
      return ListView.builder(
        physics: const ClampingScrollPhysics(),
        shrinkWrap: true,
        itemCount: 4,
        itemBuilder: (context, index) {
          return const DefaultShimmer(
            width: 20,
            height: 20,
          ).marginOnly(top: 8);
        },
      );
    }
    return ListView.builder(
      physics: const ClampingScrollPhysics(),
      shrinkWrap: true,
      itemCount: lists.length,
      itemBuilder: (context, index) {
        final currItem = lists[index];
        final name = currItem.name;
        final totalDownline = currItem.totalDownline;
        return Container(
          height: 30,
          color: (index % 2 == 0) ? GicColors.black5 : GicColors.white,
          child: Column(
            children: [
              Align(
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style:
                          GicTextStyle.body5.copyWith(color: GicColors.black2),
                    ),
                    Text(
                      totalDownline.toString(),
                      style:
                          GicTextStyle.body5.copyWith(color: GicColors.black2),
                    ),
                    Text(
                      'Detail  >',
                      style:
                          GicTextStyle.body5.copyWith(color: GicColors.black2),
                    ).gestures(
                      onTap: () => controller.onTapDetailAffiliate(
                          level: '${index + 1}'),
                    ),
                  ],
                ),
              ).marginOnly(left: 16, right: 16, top: 8),
            ],
          ),
        );
      },
    );
  }
}
