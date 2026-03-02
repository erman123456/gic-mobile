import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/claim_reward_controller.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/guide_info_widget.dart';
import 'package:jiffy/jiffy.dart';
import 'package:styled_widget/styled_widget.dart';

class ClaimRewardView extends GetView<ClaimRewardController> {
  const ClaimRewardView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'Claim'.tr),
      body: _buildBody(),
      bottomNavigationBar: Obx(() {
        return DefaultSubmitButton(
          label: 'Claim',
          isLoading: controller.isLoadingClaimProfit.isTrue,
          onTap: () => controller.claimProfit(),
        );
      }),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      final data = controller.detailNft.value;
      if (data == null) {
        return const CircularProgressIndicator().center();
      }

      return Column(
        children: [
          const SizedBox(height: 16),
          _buildHeader(data),
          const SizedBox(height: 16),
          Obx(() {
            final isSpecialClaim = controller.isSpecialClaim.value;
            if (isSpecialClaim == null) {
              return const DefaultShimmer(width: 100, height: 21);
            }

            return Text(
              isSpecialClaim
                  ? 'Special Reward Profit'
                  : 'Claim Market Maker Profit',
            );
          }),
          const SizedBox(height: 6),
          _buildProfitSection(data),
          const SizedBox(height: 16),
          Obx(() {
            return GuideInfoWidget(guideInfo: controller.guideInfo.value);
          }).padding(horizontal: 21),
        ],
      );
    });
  }

  Widget _buildHeader(MyNftEntity data) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        DefaultImageNetwork(
          imageUrl: data.image,
          width: 64,
          height: 64,
        ).clipRRect(all: 16),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(data.name, style: GicTextStyle.body1),
            const SizedBox(height: 2),
            Text('Category: ${data.accountType.name}'),
            const SizedBox(height: 2),
            [
              DefaultImageNetwork(
                imageUrl: data.rarity.image,
                width: 18,
                height: 18,
              ),
              const SizedBox(width: 8),
              Text(data.rarity.name),
            ].toRow(),
          ],
        ),
      ],
    );
  }

  Widget _buildProfitSection(MyNftEntity data) {
    return Obx(() {
      final gasFee = controller.gasFee.value;

      if (gasFee == null) {
        return DefaultShimmer(width: 1.sw, height: 48);
      }

      final monthYear = Jiffy([controller.year, controller.month, 1]).yMMMM;

      return Column(
        children: [
          [
            Text(monthYear, style: GicTextStyle.body2),
            const Spacer(),
            Text(
              gasFee.reward.toPriceFormat(),
              style: GicTextStyle.h6.copyWith(color: GicColors.green),
            ),
            const SizedBox(width: 4),
            Text(gasFee.iso, style: GicTextStyle.h6),
          ].toRow(),
          const SizedBox(height: 16),
          [
            Text('Gas Fee', style: GicTextStyle.body2),
            const Spacer(),
            Text('-${gasFee.amount.toPriceFormat()}',
                style: GicTextStyle.h6.copyWith(color: GicColors.red)),
            const SizedBox(width: 4),
            Text(gasFee.iso, style: GicTextStyle.h6),
          ].toRow(),
        ],
      );
    })
        .padding(all: 16)
        .card(color: GicColors.black4.withOpacity(0.2), elevation: 0)
        .padding(horizontal: 16);
  }
}
