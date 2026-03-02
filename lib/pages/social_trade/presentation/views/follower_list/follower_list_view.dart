import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/follower_list_controller.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:styled_widget/styled_widget.dart';

import 'follower_list_tile.dart';

class FollowerListView extends GetView<FollowerListController> {
  const FollowerListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'socialTrade.followerList.title'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Obx(() => Visibility(
              visible: controller.followList.isNotEmpty,
              child: TextFormField(
                decoration: InputDecoration(
                  enabledBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: GicColors.black4),
                  ),
                  hintText: 'label.search'.tr,
                  border: InputBorder.none,
                  hintStyle:
                      GicTextStyle.body3.copyWith(color: GicColors.black4),
                ),
              ),
            )).padding(vertical: 8, horizontal: 16),
        const Divider(height: 1),
        Obx(() {
          final itemCount = controller.followList.length;

          return Text(
            '${'socialTrade.followerList.title'.tr} ($itemCount)',
            style: GicTextStyle.h6,
          );
        }).alignment(Alignment.centerLeft).padding(
              horizontal: Dimens.horizontalPadding,
              top: 8,
              bottom: 16,
            ),
        Flexible(
          child: Obx(
            () {
              if (controller.isLoading.value) {
                return const CircularProgressIndicator().center();
              }
              if (controller.followList.isEmpty) {
                return PageBlankView(
                  title: 'socialTrade.emptyList'.tr,
                  subTitle: ''.tr,
                  imageSvg: Assets.panaIllustInvestmentData,
                ).center();
              }
              return ListView.separated(
                itemCount: controller.followList.length,
                separatorBuilder: (_, __) => const Divider(),
                itemBuilder: (_, i) => FollowerListTile(
                  item: controller.followList[i],
                ),
              );
            },
          ),
        ),
      ],
    ).padding(bottom: 16);
  }
}
