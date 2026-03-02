import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/master_update_fee_controller.dart';

class MasterUpdateFeeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MasterUpdateFeeController(Get.find()));
  }
}
