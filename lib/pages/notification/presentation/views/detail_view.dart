import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/notification/presentation/controllers/notification_detail_controller.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_html_widget.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:styled_widget/styled_widget.dart';

class DetailNotification extends GetView<NotificationDetailController> {
  const DetailNotification({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'notification.title'.tr),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Obx(() {
            if (controller.isDetailLoading.value) {
              return const DefaultShimmer(height: 12);
            }

            return Text(
              controller.currNotification.value?.title ?? '',
              style: GicTextStyle.h5,
            );
          }),
          const SizedBox(height: 9),
          Obx(() {
            if (controller.isDetailLoading.value) {
              return const DefaultShimmer(height: 10);
            }

            return Text(
              controller.currNotification.value?.createdAt
                      .toFormat('d MMMM y H:m') ??
                  '',
              style: GicTextStyle.caption2.copyWith(color: GicColors.black2),
            );
          }),
          const SizedBox(height: 24),
          Obx(() {
            if (controller.isDetailLoading.value) {
              return const DefaultShimmer(height: 200);
            }

            return DefaultHtmlWidget(
              htmlData: controller.currNotification.value?.htmlBody ?? '',
            );
          }),
        ],
      ).padding(top: 27, horizontal: 16).scrollable(),
    );
  }
}
