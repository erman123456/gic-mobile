import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/month_selection_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/claim_all_reward_controller.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:styled_widget/styled_widget.dart';

class ClaimAllRewardView extends GetView<ClaimAllRewardController> {
  const ClaimAllRewardView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'gicVerse.claimAllReward.title'.tr),
      body: _buildBody(),
      bottomNavigationBar: bottomNavigationBar(),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      if (controller.isFirstLoading.isTrue) {
        return const CircularProgressIndicator().center();
      }

      return SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Text(
              'label.selectPeriod'.tr,
              style: GicTextStyle.body4.copyWith(color: GicColors.black2),
            ),
            const SizedBox(height: 3),
            Obx(
              () {
                if (controller.periodList.isEmpty) {
                  return const CircularProgressIndicator();
                }
                return DropdownButton<MonthSelectionEntity>(
                  borderRadius: BorderRadius.circular(8),
                  value: controller.selectedPeriod.value,
                  underline: const SizedBox(),
                  isExpanded: true,
                  hint: Text('gicVerse.claimAllReward.selectPeriod'.tr),
                  icon: SvgPicture.asset(
                    Assets.lIconlyArrowDown2,
                    colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
                  ),
                  elevation: 16,
                  style: const TextStyle(color: GicColors.orange1),
                  onChanged: controller.isLoadingRewards.isTrue
                      ? null
                      : (value) {
                          if (value != null) {
                            controller.batchChange(currItem: value);
                          }
                        },
                  items: controller.periodList
                      .toList()
                      .map<DropdownMenuItem<MonthSelectionEntity>>((value) {
                    return DropdownMenuItem<MonthSelectionEntity>(
                      value: value,
                      child: Text(value.name),
                    );
                  }).toList(),
                ).padding(horizontal: 16).decorated(
                      border: Border.all(color: GicColors.orange1),
                      borderRadius: BorderRadius.circular(8),
                    );
              },
            ),
            const SizedBox(height: 16),
            Text('List NFTs'.tr),
            const SizedBox(height: 32),
            listRewards(),
          ],
        ).padding(horizontal: 16),
      );
    });
  }

  Widget listRewards() {
    return Obx(
      () {
        if (controller.selectedPeriod.value == null) {
          return PageBlankView(
            title: 'gicVerse.claimAllReward.selectPeriod'.tr,
            subTitle: ''.tr,
            imageSvg: Assets.panaIllustEmpty,
          ).center();
        }

        final myNftClaimAll = controller.myNftClaimAll.value;
        if (controller.isLoadingRewards.value || myNftClaimAll == null) {
          return const CircularProgressIndicator().center();
        }

        final records = myNftClaimAll.records;
        if (records.isEmpty) {
          return PageBlankView(
            title: 'gicVerse.claimAllReward.noReward'.tr,
            subTitle: ''.tr,
            imageSvg: Assets.panaIllustEmpty,
          ).center();
        }
        return ListView.separated(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          itemCount: records.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (_, index) {
            final currItem = records[index];

            return _itemNft(currItem.myNft, currItem.reward);
          },
        );
      },
    );
  }

  Widget _itemNft(MyNftEntity currItem, reward) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        DefaultImageNetwork(
          imageUrl: currItem.image,
          width: 82,
          height: 82,
        ).clipRRect(all: 8),
        [
          // content
          const SizedBox(height: 4),
          Text(currItem.name, style: GicTextStyle.body1),
          Text(currItem.batch.name, style: GicTextStyle.body3),
          const Spacer(),
          [
            // bottom item
            Visibility(
              visible: !currItem.isRarityNormal,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DefaultImageNetwork(
                    imageUrl: currItem.rarity.image,
                    width: 16,
                    height: 16,
                  ),
                  const SizedBox(width: 8),
                  Text(currItem.rarity.name, style: GicTextStyle.body5),
                ],
              ),
            ),
            const Spacer(),
            Text(
              '$reward GICT',
              style: GicTextStyle.h5.copyWith(color: GicColors.orange1),
            ),
            const SizedBox(width: 11),
          ] // END bottom item
              .toRow(mainAxisSize: MainAxisSize.min),
          const SizedBox(height: 4),
        ] // END content
            .toColumn(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
            )
            .padding(horizontal: 8)
            .flexible(),
      ],
    )
        .ripple()
        .gestures(
          onTap: () => GicVerseRoutes.goToMyNft(
            idMyNft: currItem.id.toString(),
          ),
        )
        .decorated(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.2),
                blurRadius: 4.0,
              ),
            ])
        .constrained(
          height: 82,
          width: 1.sw,
        )
        .padding(vertical: 4);
  }

  Widget bottomNavigationBar() {
    return Obx(
      () {
        final myNftClaimAll = controller.myNftClaimAll.value;
        final canSubmit =
            (controller.myNftClaimAll.value?.totalRewards ?? 0) != 0 &&
                !controller.isLoadingRewards.value;
        return Column(
          mainAxisAlignment: MainAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            [
              Text('label.totalRewards'.tr, style: GicTextStyle.h6),
              (controller.isLoadingRewards.value)
                  ? const DefaultShimmer(width: 150, height: 20)
                  : RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: '${myNftClaimAll?.totalRewards ?? 0} ',
                        style: GicTextStyle.h5.copyWith(color: GicColors.green),
                        children: [
                          TextSpan(
                            text: 'GICT'.tr,
                            style: GicTextStyle.h5.copyWith(
                              color: GicColors.black2,
                            ),
                          ),
                        ],
                      ),
                    ),
            ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween),
            const Divider(thickness: 2),
            [
              Text('Gas Fee', style: GicTextStyle.body5),
              (controller.isLoadingRewards.value)
                  ? const DefaultShimmer(width: 150, height: 20)
                  : RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: '${myNftClaimAll?.totalGasFee ?? 0} ',
                        style:
                            GicTextStyle.body4.copyWith(color: GicColors.red),
                        children: [
                          TextSpan(
                            text: 'GICT'.tr,
                            style: GicTextStyle.body4.copyWith(
                              color: GicColors.black2,
                            ),
                          ),
                        ],
                      ),
                    ),
            ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween),
            const SizedBox(height: 10),
            DefaultSubmitButton(
              isLoading: controller.isLoadingClaim.value,
              label: 'btnClaimNow'.tr,
              onTap: canSubmit ? () => controller.claimNow() : null,
              noPadding: true,
            ),
            const SizedBox(height: 10),
          ],
        ).safeArea().padding(horizontal: 16).decorated(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.2),
              blurRadius: 4.0,
            ),
          ],
        );
      },
    );
  }
}
