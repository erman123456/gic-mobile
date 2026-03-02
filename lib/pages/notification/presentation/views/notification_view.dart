import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/notification/presentation/controllers/notification_controller.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/widget/default_button.dart';
import 'package:gic_mobile/shared/widget/default_button_with_icon.dart';
import 'package:styled_widget/styled_widget.dart';

import 'global_notification_section.dart';
import 'notification_app_bar.dart';
import 'transaction_notification_section.dart';

class NotificationView extends GetView<NotificationController> {
  const NotificationView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NotificationAppBar(),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Obx(
          () => Row(
            children: [
              DefaultButton(
                label: 'btnMessage'.tr,
                onPressed: () => controller.changeMainTab(0),
                isActive: controller.mainTabIndex.value == 0,
              ).expanded(),
              const SizedBox(width: 12),
              DefaultButton(
                label: 'btnTransaction'.tr,
                onPressed: () {
                  controller.changeMainTab(1);
                  AnalyticsHandler.logEvent(name: 'trc_notifikasi_transaksi');
                },
                isActive: controller.mainTabIndex.value == 1,
              ).expanded()
            ],
          ),
        ).padding(horizontal: 16),
        const SizedBox(height: 8),
        _mainSpace().flexible(),
      ],
    );
  }

  Widget _mainSpace() {
    return Obx(
      () {
        final isLoggedIn = AuthTokenService.to.isAuthenticated.value;
        final trxWidget = isLoggedIn
            ? const TransactionNotificationSection()
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'notification.transactionPleaseLogin'.tr,
                    style: GicTextStyle.body1,
                    textAlign: TextAlign.center,
                  ).padding(horizontal: 16),
                  const SizedBox(height: 16),
                  DefaultButtonWithIcon(
                    label: 'Login',
                    svgAssets: Assets.bIconlyProfile,
                    onTap: () => Get.toNamed(Routes.login),
                  ),
                ],
              ).padding(horizontal: 48).center();
        return IndexedStack(
          index: controller.mainTabIndex.value,
          children: [
            const GlobalNotificationSection(),
            trxWidget,
          ],
        );
      },
    );
  }
}
