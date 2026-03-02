import 'package:get/get.dart';
import 'package:gic_mobile/pages/notification/presentation/controllers/notification_detail_controller.dart';

class NotificationDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NotificationDetailController(Get.find()));
  }
}