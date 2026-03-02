import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/follow_update_controller.dart';

class FollowUpdateBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FollowUpdateController(Get.find()));
  }
}
