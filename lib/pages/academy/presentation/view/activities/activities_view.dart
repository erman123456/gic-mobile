import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/academy/presentation/controller/activities_controller.dart';
import 'package:gic_mobile/routes/route_group/academy_routes.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

import 'activity_list_tile.dart';

class ActivitiesView extends GetView<ActivitiesController> {
  const ActivitiesView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: 'socialTrade.activity'.tr,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    final refreshHelper = controller.activitiesHelper;
    return SmartRefresher(
      key: refreshHelper.globalKey,
      controller: refreshHelper.refreshCtrl,
      enablePullDown: true,
      enablePullUp: true,
      onLoading: () => refreshHelper.loadMore(),
      onRefresh: () => refreshHelper.refresh(),
      child: Obx(() {
        if (refreshHelper.isListEmpty) {
          return Center(
            child: PageBlankView(
              width: 200,
              height: 200,
              title: 'academy.history.noData'.tr,
              imageSvg: Assets.panaIllustNoData,
            ),
          );
        }

        if (refreshHelper.isFirstLoad.value) {
          return const CircularProgressIndicator().center();
        }

        return ListView.builder(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          itemCount: refreshHelper.itemList.length,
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
                classTitle: 'academy.activities.tradingClass.title'.tr,
              ),
            );
          },
        );
      }),
    );
  }
}
