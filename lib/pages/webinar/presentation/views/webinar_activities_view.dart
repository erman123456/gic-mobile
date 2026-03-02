import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/academy/presentation/view/activities/activity_list_tile.dart';
import 'package:gic_mobile/pages/webinar/presentation/controllers/webinar_activities_controller.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class WebinarActivitiesView extends GetView<WebinarActivitiesController> {
  const WebinarActivitiesView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'Webinar Activities'.tr),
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
        if (refreshHelper.itemList.isEmpty) {
          return PageBlankView(
            width: 200,
            height: 200,
            title: 'academy.history.noData'.tr,
            imageSvg: Assets.panaIllustNoData,
          ).center();
        }
        if (refreshHelper.isFirstLoad.value) {
          return const CircularProgressIndicator().center();
        }
        return ListView.builder(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          itemCount: refreshHelper.itemList.length,
          itemBuilder: (context, index) {
            final currItem = refreshHelper.itemList[index];

            return ActivityListTile(
              imageUrl: currItem.image,
              title: currItem.title,
              subtitle: currItem.subTitle,
              dateTime: currItem.date.toString(),
              onTap: () => controller.onActivityTap(
                currItem.webinarId.toString(),
              ),
            );
          },
        );
      }).marginOnly(top: 8),
    );
  }
}
