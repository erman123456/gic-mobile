import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/forex_calendar/presentation/controllers/forex_calendar_controller.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

import 'calendar_item.dart';

class ForexCalendarView extends GetView<ForexCalendarController> {
  const ForexCalendarView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'home.forexCalendarTitle'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    final refreshHelper = controller.forexCalendarHelper;
    return SmartRefresher(
      key: refreshHelper.globalKey,
      controller: refreshHelper.refreshCtrl,
      enablePullDown: true,
      enablePullUp: true,
      onLoading: () => refreshHelper.loadMore(),
      onRefresh: () => refreshHelper.refresh(),
      child: Obx(
        () {
          if (refreshHelper.isListEmpty) {
            return PageBlankView(
              title: 'forexCalendar.noData'.tr,
              subTitle: ''.tr,
              imageSvg: Assets.panaIllustNoDataRafiki,
            ).center();
          }

          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: refreshHelper.itemList.length,
            itemBuilder: (_, index) {
              final currItem = refreshHelper.itemList[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currItem.title,
                    style: GicTextStyle.body3
                        .copyWith(fontWeight: FontWeight.w700),
                  ).padding(vertical: 6, horizontal: 8),
                  Visibility(
                    visible: currItem.data.isNotEmpty,
                    child: const Divider(height: 1),
                  ),
                  Visibility(
                    visible: currItem.data.isNotEmpty,
                    child: ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: currItem.data.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (_, indexData) {
                        final currData = currItem.data[indexData];
                        final isEven = indexData.isEven;
                        return CalendarItem(currItem: currData, isEven: isEven);
                      },
                    ),
                  ),
                ],
              ).backgroundColor(GicColors.white).padding(bottom: 12);
            },
          ).backgroundColor(GicColors.black4);
        },
      ),
    );
  }
}
