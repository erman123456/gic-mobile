import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/follower_list_controller.dart';

class FollowerListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FollowerListController(Get.find()));
  }
}
