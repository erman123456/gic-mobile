import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/notification/presentation/controllers/notification_controller.dart';
import 'package:gic_mobile/routes/route_group/notification_routes.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:jiffy/jiffy.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

import 'global_notification_item.dart';

class GlobalNotificationSection extends GetView<NotificationController> {
  const GlobalNotificationSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final refreshHelper = controller.globalNotifRefreshCtrl;

    return SmartRefresher(
      key: refreshHelper.globalKey,
      controller: refreshHelper.refreshCtrl,
      enablePullUp: true,
      enablePullDown: true,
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
          separatorBuilder: (_, __) => const Divider(height: 16, thickness: 2),
          itemBuilder: (context, index) {
            final currItem = refreshHelper.itemList[index];

            return GlobalNotificationItem(
              title: currItem.title,
              subtitle: currItem.body,
              time: Jiffy(currItem.createdAt).fromNow(),
              url: currItem.image,
              isRead: currItem.isRead,
              isTextOverflow: true,
            ).padding(horizontal: 16).gestures(
                  onTap: () => NotificationRoutes.goToHistoryDetailGlobal(
                    id: currItem.id,
                  ),
                );
          },
        );
      }),
    );
  }
}
