import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/claim_all_reward_controller.dart';

class ClaimAllRewardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ClaimAllRewardController(Get.find()));
  }
}
