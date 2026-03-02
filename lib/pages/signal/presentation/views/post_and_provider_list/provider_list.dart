import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/signal_controller.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_radio.dart';
import 'package:gic_mobile/shared/widget/default_tooltip.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

import 'provider_item.dart';

class ProviderList extends GetView<SignalController> {
  const ProviderList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    AnalyticsHandler.logEvent(name: 'trc_gic_signal_all_provider');

    return [
      TextFormField(
        controller: controller.searchAllProviderCtrl,
        decoration: InputDecoration(
          hintText: 'label.search'.tr,
          enabledBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: GicColors.black4),
          ),
          hintStyle: GicTextStyle.body3.copyWith(color: GicColors.black4),
        ),
      ).padding(horizontal: 16),
      const SizedBox(height: 10),
      Obx(
        () {
          final listOption = controller.signalProviderType;
          return [
            LayoutGrid(
              columnSizes: const [auto, auto],
              rowSizes: const [auto, auto],
              children: List.generate(
                listOption.length,
                (index) {
                  final currItem = listOption[index];
                  return DefaultRadio<int>(
                    label: currItem.name,
                    value: currItem.id,
                    groupValue: controller.accountType.value,
                    onChanged: (value) => {
                      controller.accountType.value = value,
                      controller.providerRefresh.requestRefresh(),
                    },
                  );
                },
              ).toList(),
            ),
            const Spacer(),
            _buttonFilter(),
          ].toRow().padding(horizontal: 16);
        },
      ),
      const Divider(height: 5),
      suggestion(),
      const Divider(height: 5),
      _buildProviderListTitle()
          .padding(vertical: 8, horizontal: Dimens.horizontalPadding),
      _providerList().expanded(),
      // Obx(
      //   () => DefaultFAQ(lists: controller.faqLists.value),
      // ).padding(horizontal: 16),
    ].toColumn(mainAxisSize: MainAxisSize.min);
  }

  Widget _providerList() {
    final providerRefresh = controller.providerRefresh;
    return SmartRefresher(
      key: providerRefresh.globalKey,
      enablePullUp: true,
      enablePullDown: true,
      onLoading: () => providerRefresh.loadMore(),
      onRefresh: () => providerRefresh.refresh(),
      controller: providerRefresh.refreshCtrl,
      child: Obx(() {
        if (providerRefresh.itemList.isEmpty &&
            !providerRefresh.refreshCtrl.isLoading &&
            !providerRefresh.refreshCtrl.isRefresh) {
          return PageBlankView(
            title: 'label.empty'.tr,
            subTitle: ''.tr,
            imageSvg: Assets.panaIllustInvestmentData,
          ).center();
        }

        return ListView.separated(
          physics: const ClampingScrollPhysics(),
          itemCount: providerRefresh.itemList.length,
          shrinkWrap: true,
          separatorBuilder: (_, __) => const Divider(height: 4),
          itemBuilder: (_, index) {
            final currItem = providerRefresh.itemList[index];
            return ProviderItem(
              id: currItem.id.toInt(),
              imgUrl: currItem.displayImage,
              username: currItem.name,
              signal: currItem.signal.toString(),
              subscriberFee: currItem.subscriberCharge,
              subscriber: currItem.subscriber,
              accurate: currItem.accuracy,
              statusSignalProviderType: currItem.signalProviderType.id == 1
                  ? StatusSignalProviderType.free
                  : StatusSignalProviderType.premium,
              signalProviderType: currItem.signalProviderType,
              isVerified: false,
              onTap: () {
                if (currItem.isProviderOwner) {
                  SignalRoutes.goToProviderMasterDetail(
                    currItem.id.toString(),
                  );
                } else {
                  SignalRoutes.goToProvider(currItem.id.toString());
                }
              },
            );
          },
        );
      }),
    );
  }

  Widget _buildProviderListTitle() {
    return Row(
      children: [
        Text(
          'signal.providerList'.tr,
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
      ],
    );
  }

  Widget suggestion() {
    return Obx(
      () => Visibility(
        visible: controller.suggestion.isNotEmpty,
        child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.suggestion.length,
            itemBuilder: (_, i) {
              final item = controller.suggestion[i];
              return _suggestionItem(item).padding(left: 10);
            }).height(30),
      ),
    );
  }

  Widget _suggestionItem(ItemEntity item) {
    return Row(
      children: [
        Text(
          item.name,
          style: GicTextStyle.body5.copyWith(color: GicColors.orange1),
          textAlign: TextAlign.center,
        ),
        const SizedBox(
          width: 10,
        ),
        SvgPicture.asset(
          Assets.lIconlyFail,
          width: 10,
        ),
      ],
    )
        .padding(vertical: 6, horizontal: 10) //
        .ripple()
        .decorated(
            border: Border.all(color: GicColors.orange1),
            color: GicColors.deepOrange,
            borderRadius: BorderRadius.circular(10))
        .gestures(
          onTap: () => controller.removeSuggestion(item),
        );
  }

  Widget _buttonFilter() {
    return Row(
      children: [
        Text(
          'Filter',
          style: GicTextStyle.label.copyWith(color: Colors.white),
          textAlign: TextAlign.center,
        ),
        const SizedBox(
          width: 5,
        ),
        SvgPicture.asset(
          Assets.lIconlyArrowRight2,
          width: 16,
          colorFilter: const ColorFilter.mode(GicColors.white, BlendMode.srcIn),
        ),
      ],
    )
        .padding(vertical: 6, horizontal: 10) //
        .ripple()
        .decorated(
            color: GicColors.orange1, borderRadius: BorderRadius.circular(4))
        .gestures(onTap: () => controller.showPostFilter());
  }
}
