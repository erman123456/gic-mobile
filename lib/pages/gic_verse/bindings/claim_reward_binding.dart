import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/claim_reward_controller.dart';

class ClaimRewardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ClaimRewardController(Get.find()));
  }
}
