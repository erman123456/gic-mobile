import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_community_controller.dart';
import 'package:gic_mobile/pages/profile/presentation/views/community/item_card.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:styled_widget/styled_widget.dart';

class ProfileCommunity extends GetView<ProfileCommunityController> {
  const ProfileCommunity({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'profile.community'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return ListView(
      children: <Widget>[
        Text(
          'profile.community.title'.tr,
          style: GicTextStyle.h5.copyWith(
            color: GicColors.black,
          ),
        ).padding(bottom: 8),
        Text(
          'profile.community.subtitle'.tr,
          style: GicTextStyle.label.copyWith(
            color: GicColors.black2,
          ),
        ).padding(bottom: 12),
        Obx(() {
          if (controller.isLoading.isTrue) {
            return Column(
              children: List.generate(
                3,
                (_) => const DefaultShimmer(height: 64).padding(vertical: 6),
              ).toList(),
            );
          }

          return ListView.builder(
            physics: const ClampingScrollPhysics(),
            shrinkWrap: true,
            itemCount: controller.communityList.length,
            itemBuilder: (_, int index) {
              final currItem = controller.communityList[index];

              return ItemCard(
                iconSvgPath: currItem.image,
                titleText: currItem.title,
                subtitleText: currItem.subtitle,
                subtitleCaptionText: currItem.description,
                onTap: () => Utils.openUrl(currItem.link),
              );
            },
          );
        }),
        const SizedBox(height: 18),
        Text(
          'profile.sosmed.title'.tr,
          style: GicTextStyle.h5.copyWith(
            color: GicColors.black,
          ),
        ).padding(top: 18, bottom: 8),
        Text(
          'profile.sosmed.subtitle'.tr,
          style: GicTextStyle.label.copyWith(
            color: GicColors.black2,
          ),
        ).padding(bottom: 12),
        Obx(() {
          if (controller.isLoading.isTrue) {
            return Column(
              children: List.generate(
                3,
                (_) => const DefaultShimmer(height: 64).padding(vertical: 6),
              ).toList(),
            );
          }

          return ListView.builder(
            physics: const ClampingScrollPhysics(),
            shrinkWrap: true,
            itemCount: controller.sosmedList.length,
            itemBuilder: (_, int index) {
              final currItem = controller.sosmedList[index];

              return ItemCard(
                iconSvgPath: currItem.image,
                titleText: currItem.title,
                subtitleText: currItem.subtitle,
                subtitleCaptionText: currItem.description,
                onTap: () => Utils.openUrl(currItem.link),
              );
            },
          );
        }),
      ],
    ).paddingDirectional(
      horizontal: Dimens.horizontalPadding,
      vertical: Dimens.verticalPadding,
    );
  }
}
