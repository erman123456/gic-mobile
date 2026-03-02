import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/follow_master_controller.dart';

class FollowMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FollowMasterController(Get.find()));
  }
}
