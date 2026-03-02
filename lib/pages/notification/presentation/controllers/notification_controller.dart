import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/notification/data/notification_repo.dart';
import 'package:gic_mobile/pages/notification/domain/entity/notification_entity.dart';
import 'package:gic_mobile/pages/notification/presentation/views/notification_option_menu.dart';
import 'package:gic_mobile/routes/route_group/notification_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class NotificationController extends GetxController {
  final Rx<Offset> tapPosition = const Offset(0, 0).obs;

  final RefreshControllerHelper<NotificationEntity> transactionNotifRefreshCtrl;
  final RefreshControllerHelper<NotificationEntity> globalNotifRefreshCtrl;

  final authTokenService = Get.find<AuthTokenService>();

  final mainTabIndex = 0.obs;

  final INotificationRepository repo;

  NotificationController(this.repo)
      : transactionNotifRefreshCtrl =
            RefreshControllerHelper<NotificationEntity>(
          loadList: (page) async {
            // return kosong klo misalnya belum login
            if (AuthTokenService.to.isAuthenticated.isFalse) {
              return const Right([]);
            }
            return repo.getNotificationList(page: page);
          },
        ),
        globalNotifRefreshCtrl = RefreshControllerHelper<NotificationEntity>(
          loadList: (page) => repo.getGlobalNotification(page: page),
        );

  void resetController() {
    globalNotifRefreshCtrl.refresh();

    // klo logout, enggak perlu refresh
    if (AuthTokenService.to.isAuthenticatedValue) {
      transactionNotifRefreshCtrl.refresh();
    }
  }

  // untuk ubah status read
  Future<void> getNotificationDetail(int id) async {
    final res = await repo.getNotificationDetail(id);

    res.fold(
      (l) => errorSnackbar(l),
      (r) => null,
    );
  }

  Future<void> deleteNotification(int id) async {
    final res = await repo.deleteNotificationById(id);

    res.fold(
      (l) => errorSnackbar(l),
      (r) => null,
    );
  }

  Future<void> toDetail(int id) async {
    await NotificationRoutes.goToHistoryDetail(id: id);

    transactionNotifRefreshCtrl.requestRefresh();
  }

  Future<void> showOptionMenu(int listIndex) async {
    final position = RelativeRect.fromRect(
        Size.zero.center(tapPosition.value) & Size.zero,
        Offset.zero & Get.size);

    final NotifOptionAction? res = await showMenu<NotifOptionAction>(
      context: Get.context!,
      position: position,
      items: <PopupMenuEntry<NotifOptionAction>>[const NotifOptionEntry()],
    );

    if (res != null) {
      switch (res) {
        case NotifOptionAction.markAsRead:
          getNotificationDetail(listIndex);
          transactionNotifRefreshCtrl.requestRefresh();
          break;
        case NotifOptionAction.delete:
          deleteNotification(listIndex);
          transactionNotifRefreshCtrl.requestRefresh();
          break;
      }
    }
  }

  Future<void> changeMainTab(int index) async {
    if (index != mainTabIndex.value) {
      mainTabIndex.value = index;
    }
  }
}
