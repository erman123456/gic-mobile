import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/following_list_controller.dart';

class FollowingListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FollowingListController(Get.find()));
  }
}
