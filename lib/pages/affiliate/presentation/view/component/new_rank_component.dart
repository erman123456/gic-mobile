import 'dart:math';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/affiliate/presentation/controllers/component_rank_controller.dart';
import 'package:gic_mobile/routes/route_group/affiliate_routes.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/internal_package/linear_percent_indicator.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/default_tooltip.dart';
import 'package:gic_mobile/shared/widget/default_tooltip_icon.dart';
import 'package:styled_widget/styled_widget.dart';

class NewRankComponent extends GetView<ComponentRankController> {
  const NewRankComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    AnalyticsHandler.logEvent(name: 'trc_gic_affiliate_pangkat');

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'affiliate.rank.title'.tr,
          style: GicTextStyle.h5.copyWith(color: GicColors.black1),
        ),
        _userRankCard(),
        const SizedBox(height: 16),
        _allRank(),
        const SizedBox(height: 16),
        _progress(),
        const SizedBox(height: 32),
        _ibRegistration(),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _userRankCard() {
    return Obx(() {
      final data = controller.rankData.value;

      if (data == null) {
        return DefaultShimmer(height: 128, width: 1.sw).padding(top: 16);
      }

      if (!data.isRegistered) {
        return const SizedBox();
      }

      return Stack(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.currentRank,
                style: GicTextStyle.h4.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                'affiliate.rank.label1'.tr,
                style: GicTextStyle.caption2.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    '${data.currentRankCommission} ${data.currentRankCommissionUnit}',
                    style: GicTextStyle.caption1.copyWith(color: Colors.white),
                  ),
                  const SizedBox(width: 4),
                  DefaultTooltip(
                    message: 'affiliate.rank.tooltip'.trParams({
                      'currentRank': data.currentRank,
                      'amount': data.currentRankCommission,
                      'unit': data.currentRankCommissionUnit,
                    }),
                    child: const DefaultTooltipIcon(
                      size: 14,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Text(
                'affiliate.rank.label2'.tr,
                style: GicTextStyle.caption2.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                data.description,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white),
              ),
            ],
          )
              .padding(horizontal: 16, vertical: 12)
              .decorated(
                borderRadius: BorderRadius.circular(8),
                image: const DecorationImage(
                  image: AssetImage(Assets.bgOrangeAbstract),
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                ),
              )
              .padding(top: 16),
          DefaultImageNetwork(
            imageUrl: data.currentRankImage,
            height: 102,
            width: 84,
            fit: BoxFit.contain,
          ).positioned(top: 0, right: 24),
        ],
      );
    });
  }

  Widget _allRank() {
    return Obx(() {
      final data = controller.rankData.value;

      if (data == null) {
        return DefaultShimmer(height: 92, width: 1.sw);
      }

      if (!data.isRegistered) {
        return const SizedBox();
      }

      final rankList = <Widget>[];
      for (var e in data.rank) {
        rankList.add(
          _rankItem(
            imageUrl: e.image,
            rankName: e.rank,
            prizeRange: e.commission,
            priceUnit: e.commissionUnit,
          ),
        );

        rankList.add(const VerticalDivider(color: GicColors.black4).height(48));
      }

      rankList.removeLast();

      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'affiliate.ibBonus.title'.tr,
            style: GicTextStyle.h5,
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: rankList,
          )
        ],
      ).padding(horizontal: 16, vertical: 8).decorated(
            color: GicColors.black5,
            borderRadius: BorderRadius.circular(8),
          );
    });
  }

  Widget _rankItem({
    required String imageUrl,
    required String rankName,
    required String prizeRange,
    required String priceUnit,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            DefaultImageNetwork(
              imageUrl: imageUrl,
              height: 38,
              width: 38,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 4),
            AutoSizeText(
              rankName,
              style: GicTextStyle.label,
            ),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          mainAxisSize: MainAxisSize.min,
          children: [
            AutoSizeText(prizeRange, style: GicTextStyle.h6),
            const SizedBox(width: 4),
            AutoSizeText(priceUnit, style: GicTextStyle.caption2),
          ],
        ),
      ],
    );
  }

  Widget _progress() {
    return Obx(() {
      final data = controller.rankData.value;

      if (data == null) {
        return DefaultShimmer(height: 164, width: 1.sw);
      }

      if (!data.isRegistered) {
        return const SizedBox();
      }

      final currentTargetEquity = data.currentTotalEquityDownline;
      final nextTargetEquity = data.nextTotalEquityDownline;
      final nextTargetRank = data.nextRank;
      final rules = data.rules;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Progress'.tr, style: GicTextStyle.h5),
          const SizedBox(height: 4),
          Text(
            'affiliate.rank.label5'.tr,
            style: GicTextStyle.label.copyWith(color: GicColors.black3),
          ),
          _linearProgress(
            currentValue: min(currentTargetEquity, nextTargetEquity),
            currentValueDisplay:
                currentTargetEquity.toPriceFormat(useTwoDigit: true),
            maxValue: nextTargetEquity,
            maxValueDisplay: nextTargetEquity.toPriceFormat(useTwoDigit: true),
            nextTarget: nextTargetRank,
            unit: data.nextTotalEquityDownlineUnit,
          ),
          const SizedBox(height: 8),
          _linearProgress(
            currentValue:
                min(data.currentTotalDownline, data.nextTotalDownline),
            currentValueDisplay: data.currentTotalDownline.toString(),
            maxValue: data.nextTotalDownline,
            maxValueDisplay: data.nextTotalDownline.toString(),
            nextTarget: nextTargetRank,
            unit: data.currentTotalDownlineUnit,
          ),
          const SizedBox(height: 18),
          Text(
            'affiliate.meetRequirementToNextLevel'.trParams({
              'nextRank': data.nextRank,
            }),
            style: GicTextStyle.body5.copyWith(color: GicColors.black2),
            textAlign: TextAlign.center,
          ).padding(horizontal: 24),
          const SizedBox(height: 16),
          const Divider(thickness: 1, height: 2, color: GicColors.black4)
              .width(double.infinity),
          const SizedBox(height: 8),
          ListView.builder(
            physics: const ClampingScrollPhysics(),
            shrinkWrap: true,
            itemCount: rules.length,
            itemBuilder: (context, index) => Text(
              rules[index],
              style: GicTextStyle.caption2,
            ).padding(vertical: 1),
          )
        ],
      ).padding(horizontal: 16, vertical: 8).decorated(
            color: GicColors.black5,
            borderRadius: BorderRadius.circular(8),
          );
    });
  }

  Widget _linearProgress({
    required num currentValue,
    required num maxValue,
    required String currentValueDisplay,
    required String maxValueDisplay,
    required String nextTarget,
    required String unit,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        LinearPercentIndicator(
          widgetIndicator: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$currentValueDisplay $unit',
                style: GicTextStyle.caption2.copyWith(color: GicColors.white),
                textAlign: TextAlign.center,
              ).padding(horizontal: 8, vertical: 4).decorated(
                    color: GicColors.orange1,
                    borderRadius: BorderRadius.circular(4),
                  ),
              SvgPicture.asset(
                Assets.chatBottomIndicator,
                width: 8,
              ).padding(left: 16),
              const SizedBox(height: 14),
            ],
          ),
          lineHeight: 12.0,
          barRadius: const Radius.circular(6),
          percent: currentValue / maxValue,
          backgroundColor: GicColors.black4,
          progressColor: GicColors.orange1,
          padding: EdgeInsets.zero,
          animation: true,
          animationDuration: 1500,
          animateFromLastPercent: true,
        ),
        const SizedBox(height: 8),
        Text(
          'Target $nextTarget : $maxValueDisplay $unit',
          style: GicTextStyle.caption2.copyWith(color: GicColors.white),
          textAlign: TextAlign.center,
        )
            .padding(horizontal: 21, vertical: 6)
            .decorated(
              color: GicColors.orange1,
              borderRadius: BorderRadius.circular(8),
            )
            .alignment(Alignment.centerRight)
      ],
    ).padding(top: 32);
  }

  Widget _ibRegistration() {
    return Obx(() {
      final data = controller.rankData.value;

      if (data == null) {
        return DefaultShimmer(height: 164, width: 1.sw);
      }

      if (data.isRegistered) {
        return const SizedBox();
      }

      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const DefaultImageAsset(
            asset: Assets.panaIllustFilingSystem,
            width: Dimens.blankImageSize,
            height: Dimens.blankImageSize,
          ),
          const SizedBox(height: 26),
          Text(
            'affiliate.rank.ibRegister.title'.tr,
            textAlign: TextAlign.center,
            style: GicTextStyle.h5.copyWith(color: GicColors.black),
          ).padding(horizontal: 24),
          const SizedBox(height: 8),
          Text(
            'affiliate.rank.ibRegister.body'.tr,
            textAlign: TextAlign.center,
            style: GicTextStyle.body3.copyWith(color: GicColors.black2),
          ),
          const SizedBox(height: 64),
          DefaultSubmitButton(
            label: 'btnRegister'.tr,
            noPadding: true,
            onTap: () => UserInfoUtils().nextUserJourney(
              journeyCompleteCallback: () => AffiliateRoutes.goToRegisterIb(),
            ),
          ),
        ],
      );
    }).constrained(maxHeight: 500, maxWidth: 1.sw);
  }
}
