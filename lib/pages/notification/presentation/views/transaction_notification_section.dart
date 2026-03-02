import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/notification/presentation/controllers/notification_controller.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:jiffy/jiffy.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';
import 'notification_item.dart';

class TransactionNotificationSection extends GetView<NotificationController> {
  const TransactionNotificationSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return buildBody();
  }

  Widget buildBody() {
    final refreshHelper = controller.transactionNotifRefreshCtrl;

    return SmartRefresher(
      key: refreshHelper.globalKey,
      controller: refreshHelper.refreshCtrl,
      enablePullUp: true,
      enablePullDown: controller.authTokenService.isAuthenticated.value,
      onLoading: () => refreshHelper.loadMore(),
      onRefresh: () => refreshHelper.refresh(),
      child: Obx(() {
        if (refreshHelper.isListEmpty) {
          return PageBlankView(
            title: 'notification.emptyHeader'.tr,
            subTitle: 'notification.emptyBody'.tr,
            imageSvg: Assets.panaIllustNotes,
          ).center();
        }

        return ListView.separated(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          itemCount: refreshHelper.itemList.length,
          separatorBuilder: (_, __) => const Divider(height: 4, thickness: 2),
          itemBuilder: (context, index) {
            final currItem = refreshHelper.itemList[index];

            return NotificationItem(
              title: currItem.title,
              subtitle: currItem.body,
              time: Jiffy(currItem.createdAt).fromNow(),
              url: currItem.icon ?? '',
              isRead: currItem.isRead,
              onTap: () {
                if (currItem.mobileAppRoute != null) {
                  controller.getNotificationDetail(currItem.id.toInt());
                  Get.toNamed(
                    currItem.mobileAppRoute!,
                    arguments: currItem.mobileAppRouteData,
                  );
                  return;
                }
                controller.toDetail(currItem.id.toInt());
              },
              onLongPress: () => controller.showOptionMenu(currItem.id.toInt()),
            )
                .gestures(
                  onTapDown: (tapDownDetails) => controller.tapPosition.value =
                      tapDownDetails.globalPosition,
                )
                .padding(horizontal: 16);
          },
        );
      }),
    );
  }
}
