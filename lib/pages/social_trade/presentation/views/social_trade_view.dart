import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/user_item.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/social_trade_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/view/faq_view.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_tooltip.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/social_trade_controller.dart';

class SocialTradeView extends GetView<SocialTradeController> {
  const SocialTradeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  DefaultAppBar _buildAppBar() {
    return DefaultAppBar(
      title: 'GIC Social Trade'.tr,
      actions: [
        PopupMenuButton<int>(
          offset: const Offset(0, 56),
          icon: SvgPicture.asset(
            Assets.lIconlyFilter,
            width: 15,
            height: 15,
            colorFilter: const ColorFilter.mode(GicColors.black1, BlendMode.srcIn),
          ),
          onSelected: (selectedIndex) {
            final isAuthenticated =
                Get.find<AuthTokenService>().isAuthenticated.value;
            if (!isAuthenticated) {
              Get.toNamed(Routes.login);
              return;
            }

            switch (selectedIndex) {
              case 1:
                Get.toNamed(SocialTradeRoutes.followingList());
                break;
              case 2:
                Get.toNamed(SocialTradeRoutes.manageMaster());
                break;
              case 3:
                Get.to(
                  () => FaqView(
                    title: 'FAQ Signal'.tr,
                    faqLists: controller.listFaq.toList(),
                  ),
                );
                break;
            }
          },
          itemBuilder: (_) => [
            PopupMenuItem(
              value: 1,
              child: Text(
                'socialTrade.followingList.title'.tr,
                style: GicTextStyle.caption1.copyWith(
                  color: GicColors.black2,
                ),
              ),
            ),
            PopupMenuItem(
              value: 2,
              child: Text(
                'gicTrade.manageMaster'.tr,
                style: GicTextStyle.caption1.copyWith(
                  color: GicColors.black2,
                ),
              ),
            ),
            PopupMenuItem(
              value: 3,
              child: Text(
                'profile.support.faq'.tr,
                style: GicTextStyle.caption1.copyWith(
                  color: GicColors.black2,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBody() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextFormField(
          controller: controller.searchCtrl,
          decoration: InputDecoration(
            hintText: 'label.search'.tr,
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: GicColors.black4),
            ),
            hintStyle: GicTextStyle.body3.copyWith(color: GicColors.black4),
          ),
        ).padding(vertical: 8, horizontal: 16),
        const Divider(height: 1),
        _buildListMasterTitle().padding(horizontal: Dimens.horizontalPadding),
        Obx(() {
          if (controller.isFirstLoad.value) {
            return const Center(child: CircularProgressIndicator());
          }

          final refreshHelper = controller.masterListItemRefresh;

          return SmartRefresher(
            enablePullUp: true,
            onLoading: () => refreshHelper.loadMore(),
            onRefresh: () => refreshHelper.refresh(),
            controller: refreshHelper.refreshCtrl,
            physics: const ClampingScrollPhysics(),
            child: Obx(() {
              if (refreshHelper.isListEmpty) {
                return PageBlankView(
                  title: 'socialTrade.emptyList'.tr,
                  subTitle: ''.tr,
                  imageSvg: Assets.panaIllustInvestmentData,
                ).center();
              }

              return ListView.separated(
                physics: const ClampingScrollPhysics(),
                shrinkWrap: true,
                itemCount: refreshHelper.itemList.length,
                separatorBuilder: (_, __) => const Divider(
                  height: 1,
                  color: GicColors.black3,
                ).padding(vertical: 8),
                itemBuilder: (_, index) {
                  final currItem = refreshHelper.itemList[index];

                  return UserItem(
                    follower: currItem.follower.toString(),
                    drawdown: currItem.maxdrawdown.toString(),
                    id: currItem.id.toInt(),
                    imgUrl: currItem.image,
                    username: currItem.name,
                    gain: currItem.gain,
                    followerCount: currItem.follower,
                    isVerified: true,
                    onTap: () => Get.toNamed(
                      SocialTradeRoutes.detailMaster(currItem.id.toString()),
                    ),
                    chart: currItem.chartDaily,
                  );
                },
              );
            }),
          ).flexible();
        }),
      ],
    );
  }

  Widget _buildListMasterTitle() {
    return Row(
      children: [
        Text(
          'socialTrade.masterList.label'.tr,
          style: GicTextStyle.h6,
        ),
        DefaultTooltip(
          message: 'socialTrade.refreshInfo'.tr,
          child: SvgPicture.asset(
            Assets.lIconlyDangerCircle,
            width: 12,
            height: 12,
            colorFilter: const ColorFilter.mode(GicColors.black2, BlendMode.srcIn),
          ).padding(all: 4).ripple().padding(left: 4),
        ),
        const Spacer(),
        TextButton(
          onPressed: () => controller.showFilter(),
          child: Text(
            'Filter',
            style: GicTextStyle.labelButton.copyWith(
              fontWeight: FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  }
}
