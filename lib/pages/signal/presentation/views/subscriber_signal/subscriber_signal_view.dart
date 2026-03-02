import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/subscriber_signal_controller.dart';
import 'package:gic_mobile/pages/signal/presentation/views/subscriber_signal/subscriber_list_item.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class SubscriberSignalView extends GetView<SubscriberSignalController> {
  const SubscriberSignalView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'signal.subscriberList.title'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        TextFormField(
          controller: controller.searchPatternCtrl,
          decoration: InputDecoration(
            hintText: 'label.search'.tr,
            border: InputBorder.none,
            hintStyle: GicTextStyle.body3.copyWith(color: GicColors.black4),
          ),
        ).padding(horizontal: 16),
        const Divider(height: 1),
        Text(
          'signal.subscriberList.title'.tr,
          style: GicTextStyle.h6,
        )
            .padding(
              vertical: 8,
              horizontal: Dimens.horizontalPadding,
            )
            .alignment(Alignment.centerLeft),
        _providerList().flexible(),
      ],
    );
  }

  Widget _providerList() {
    final refreshHelper = controller.providerHelper;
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
            title: 'signal.subscriber.emptyList'.tr,
            subTitle: 'signal.subscriber.emptyList.subtitle'.tr,
            imageSvg: Assets.panaIllustInvestmentData,
          );
        }

        return ListView.separated(
          physics: const ClampingScrollPhysics(),
          itemCount: refreshHelper.itemList.length,
          separatorBuilder: (_, __) => const Divider(height: 12, thickness: .5),
          itemBuilder: (_, index) {
            final currItem = refreshHelper.itemList[index];
            return SubscriberListItem(item: currItem);
          },
        );
      }),
    );
    // ).height(itemCount >= 10 ? 500 : (itemCount * 60) + 42);
  }
}
