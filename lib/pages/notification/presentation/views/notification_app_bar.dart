import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

import '../controllers/notification_controller.dart';

class NotificationAppBar extends GetView<NotificationController>
    implements PreferredSizeWidget {
  @override
  final Size preferredSize;

  const NotificationAppBar({
    Key? key,
    this.preferredSize = const Size.fromHeight(kToolbarHeight),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: false,
      elevation: 0,
      title: [
        Text(
          'notification.title'.tr,
          style: GicTextStyle.h4.copyWith(color: GicColors.black),
        ),
      ].toRow(),
      // leading: IconButton(
      //   icon: SvgPicture.asset(
      //     Assets.lIconlyArrowLeft,
      //     color: const Color(0xFF25282B),
      //     width: 24,
      //     height: 24,
      //   ),
      //   onPressed: () => Get.back(),
      // ),
      // actions: [
      //   Obx(() {
      //     return Visibility(
      //       visible: controller.listItem.isNotEmpty &&
      //           AuthTokenService().isAuthenticatedValue,
      //       child: TextButton(
      //         onPressed: () => controller.clearNotification(),
      //         child: Text(
      //           'btnClearAll'.tr,
      //           style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
      //         ),
      //       ),
      //     );
      //   }),
      // ],
    );
  }
}
