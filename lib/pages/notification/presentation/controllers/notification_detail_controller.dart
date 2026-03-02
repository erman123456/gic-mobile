import 'package:get/get.dart';
import 'package:gic_mobile/pages/notification/data/notification_repo.dart';
import 'package:gic_mobile/pages/notification/domain/entity/notification_entity.dart';
import 'package:gic_mobile/routes/route_group/notification_routes.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class NotificationDetailController extends GetxController {
  final isDetailLoading = false.obs;
  final Rxn<NotificationEntity> currNotification = Rxn();

  final INotificationRepository repo;

  NotificationDetailController(this.repo);

  @override
  void onInit() {
    final id = NotificationRoutes.getId() ?? -1;
    if (id < 0) {
      Get.back();
      return;
    }

    getNotificationDetail(id);

    super.onInit();
  }

  Future<void> getNotificationDetail(int id) async {
    isDetailLoading.value = true;
    final res = await repo.getNotificationDetail(id);
    isDetailLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => currNotification.value = r,
    );
  }
}
