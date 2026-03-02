import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/signal_controller.dart';
import 'package:gic_mobile/pages/signal/presentation/views/post_and_provider_list/provider_followed_item.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class ProviderFollowedView extends GetView<SignalController> {
  const ProviderFollowedView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'signal.followedList'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        TextFormField(
          controller: controller.searchFollowedProviderCtrl,
          decoration: InputDecoration(
            hintText: 'label.search'.tr,
            border: InputBorder.none,
            hintStyle: GicTextStyle.body3.copyWith(color: GicColors.black4),
          ),
        ).padding(vertical: 8, horizontal: 16),
        const Divider(height: 1),
        _buildFollowedListTitle().padding(
          horizontal: Dimens.horizontalPadding,
          bottom: 8,
        ),
        _followedProviderList(),
      ],
    );
  }

  Widget _followedProviderList() {
    final refreshHelper = controller.followedProviderHelper;
    return SmartRefresher(
      key: refreshHelper.globalKey,
      controller: refreshHelper.refreshCtrl,
      enablePullDown: true,
      enablePullUp: true,
      onLoading: () => refreshHelper.loadMore(),
      onRefresh: () => refreshHelper.refresh(),
      child: Obx(() {
        if (refreshHelper.isFirstLoad.value) {
          return const SizedBox();
        }

        if (refreshHelper.itemList.isEmpty && refreshHelper.isNotProcessing) {
          return PageBlankView(
            title: 'signal.subscribed.emptyList'.tr,
            subTitle: ''.tr,
            imageSvg: Assets.panaIllustInvestmentData,
          ).center();
        }

        return ListView.separated(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          itemCount: refreshHelper.itemList.length,
          separatorBuilder: (_, __) => const Divider(height: 4),
          itemBuilder: (_, index) {
            final currItem = refreshHelper.itemList[index];
            final currProvider = currItem.signalProvider;

            return ProviderFollowedItem(
              item: currItem,
              onTap: () {
                if (currProvider.isProviderOwner) {
                  SignalRoutes.goToProviderMasterDetail(
                    currProvider.id.toString(),
                  );
                } else {
                  SignalRoutes.goToProvider(currProvider.id.toString());
                }
              },
            );
          },
        );
      }),
    ).flexible();
  }

  Widget _buildFollowedListTitle() {
    return Row(
      children: [
        Text(
          'signal.followedList'.tr,
          style: GicTextStyle.h6,
        ),
        // DefaultTooltip(
        //   message: 'socialTrade.refreshInfo'.tr,
        //   child: SvgPicture.asset(
        //     Assets.lIconlyDangerCircle,
        //     width: 12,
        //     height: 12,
        //     color: GicColors.black2,
        //   ).padding(all: 4).ripple().padding(left: 4),
        // ),
      ],
    ).padding(top: 10);
  }
}
