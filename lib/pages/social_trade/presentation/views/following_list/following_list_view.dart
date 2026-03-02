import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/following_list_controller.dart';
import 'package:gic_mobile/routes/route_group/social_trade_routes.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/outline_button.dart';
import 'package:styled_widget/styled_widget.dart';

import 'master_list_tile.dart';

class FollowingListView extends GetView<FollowingListController> {
  const FollowingListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: 'socialTrade.followingList.title'.tr,
        actions: [
          SvgPicture.asset(
            Assets.history,
            width: 20,
            height: 20,
            colorFilter: const ColorFilter.mode(GicColors.black1, BlendMode.srcIn),
          ).padding(right: 16).gestures(
            onTap: () =>
                Get.toNamed(
                  SocialTradeRoutes.historyFollowingList(),
                ),
          ),
        ],
      ),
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
                hintStyle: GicTextStyle.body3.copyWith(color: GicColors.black4),
              ),
            ),
        )).padding(vertical: 8, horizontal: 16),
        const Divider(height: 1),
        Obx(() {
          final itemCount = controller.followList.length;
          return Text(
            '${'socialTrade.masterList.label'.tr} ($itemCount)',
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
              return RefreshIndicator(
                onRefresh: () => controller.getList(),
                child: ListView.separated(
                  itemCount: controller.followList.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (_, i) =>
                      MasterListTile(
                        item: controller.followList[i],
                        btnAction: GicOutlineButton(
                          label: 'label.viewDetail'.tr,
                          onTap: () =>
                              controller.followingDetail(controller
                                  .followList[i]),
                          paddingHorizontal: 8,
                          paddingVertical: 8,
                        ),
                      ),
                ),
              );
            },
          ),
        ),
      ],
    ).padding(bottom: 16);
  }
}
