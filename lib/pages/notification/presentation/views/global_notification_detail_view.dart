import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/notification/presentation/controllers/notification_detail_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_html_widget.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:jiffy/jiffy.dart';
import 'package:styled_widget/styled_widget.dart';

class GlobalNotificationDetailView
    extends GetView<NotificationDetailController> {
  const GlobalNotificationDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'notification.title'.tr),
      body: buildBody().scrollable(),
    );
  }

  Widget buildBody() {
    return Obx(() {
      final data = controller.currNotification.value;
      if (data == null) {
        return const CircularProgressIndicator().center();
      }

      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            data.title,
            style: GicTextStyle.h5.copyWith(color: GicColors.orange1),
          ),
          const SizedBox(height: 4),
          Text(
            Jiffy(data.createdAt).fromNow(),
            style: GicTextStyle.caption2.copyWith(color: GicColors.black3),
          ),
          const SizedBox(height: 8),
          DefaultImageNetwork(
            imageUrl: data.image,
            fit: BoxFit.cover,
            showImagePreviewOnTap: true,
          ).aspectRatio(aspectRatio: 2 / 1).clipRRect(all: Dimens.borderRadius),
          const SizedBox(height: 8),
          DefaultHtmlWidget(htmlData: data.htmlBody),
        ],
      );
    }).padding(all: 16);
  }
}
