import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/academy/presentation/controller/activities_controller.dart';
import 'package:gic_mobile/routes/route_group/academy_routes.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

import 'activity_list_tile.dart';

class HistoriesView extends GetView<ActivitiesController> {
  const HistoriesView({Key? key}) : super(key: key);

  static final emptyDataWidget = Center(
    child: PageBlankView(
      width: 200,
      height: 200,
      title: 'academy.history.noData'.tr,
      imageSvg: Assets.panaIllustNoData,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'socialTrade.activity'.tr),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildClassListSection(
              title: 'academy.activities.tradingClass.title'.tr,
              onTapSeeMore: () => AcademyRoutes.goToActivities()),
          _buildWebinarListSection(
            title: 'Webinar',
            onTapSeeMore: () => controller.onTapWebinarShowMore(),
          ),
        ],
      ),
    );
  }

  Widget _buildClassListSection({
    required String title,
    VoidCallback? onTapSeeMore,
  }) {
    final refreshHelper = controller.activitiesLimitHelper;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _headerListSection(title: title, onTapSeeMore: onTapSeeMore),
        SmartRefresher(
          key: refreshHelper.globalKey,
          controller: refreshHelper.refreshCtrl,
          enablePullDown: true,
          enablePullUp: true,
          onLoading: () => refreshHelper.loadMore(),
          onRefresh: () => refreshHelper.refresh(),
          child: Obx(() {
            if (refreshHelper.isListEmpty) {
              return emptyDataWidget;
            }

            if (refreshHelper.isFirstLoad.value) {
              return const CircularProgressIndicator().center();
            }

            return ListView.builder(
              physics: const ClampingScrollPhysics(),
              shrinkWrap: true,
              itemCount: min(refreshHelper.itemList.length, 3),
              itemBuilder: (_, i) {
                final currItem = refreshHelper.itemList[i].academyScheduleClass;
                final classId = currItem.id.toString();
                final scheduleId =
                    refreshHelper.itemList[i].academyScheduleClassId.toString();

                return ActivityListTile(
                  imageUrl: currItem.image,
                  title: currItem.title,
                  subtitle: currItem.subTitle,
                  dateTime: currItem.date,
                  onTap: () => AcademyRoutes.goToRegisterView(
                    classId: classId,
                    scheduleId: scheduleId,
                    classTitle: title,
                  ),
                );
              },
            );
          }),
        ).height(0.5.sh),
      ],
    );
  }

  Widget _buildWebinarListSection({
    required String title,
    VoidCallback? onTapSeeMore,
  }) {
    final refreshHelper = controller.webinarHelper;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _headerListSection(title: title, onTapSeeMore: onTapSeeMore),
        SmartRefresher(
          key: refreshHelper.globalKey,
          controller: refreshHelper.refreshCtrl,
          enablePullDown: true,
          enablePullUp: true,
          onLoading: () => refreshHelper.loadMore(),
          onRefresh: () => refreshHelper.refresh(),
          child: Obx(() {
            if (refreshHelper.isListEmpty) {
              return emptyDataWidget;
            }

            if (refreshHelper.isFirstLoad.value) {
              return const CircularProgressIndicator().center();
            }
            return ListView.builder(
              physics: const ClampingScrollPhysics(),
              shrinkWrap: true,
              itemCount: min(refreshHelper.itemList.length, 3),
              itemBuilder: (_, i) {
                final currItem = refreshHelper.itemList[i];

                return ActivityListTile(
                  imageUrl: currItem.image,
                  title: currItem.title,
                  subtitle: currItem.subTitle,
                  dateTime: currItem.date.toString(),
                  onTap: () => controller.onTapWebinarDetail(
                    currItem.webinarId.toString(),
                  ),
                );
              },
            );
          }),
        ).height(0.5.sh),
      ],
    );
  }

  Widget _headerListSection({
    required String title,
    VoidCallback? onTapSeeMore,
  }) {
    return Row(
      children: [
        Text(
          title,
          style: GicTextStyle.h5.copyWith(color: GicColors.black1),
        ),
        const Spacer(),
        TextButton(onPressed: onTapSeeMore, child: Text('btnSeeMore'.tr)),
      ],
    ).marginOnly(
        left: Dimens.horizontalPadding, right: Dimens.horizontalPadding / 2);
  }
}
