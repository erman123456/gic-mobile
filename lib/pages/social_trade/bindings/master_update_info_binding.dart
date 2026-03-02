import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/master_update_info_controller.dart';

class MasterUpdateInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MasterUpdateInfoController(Get.find()));
  }
}
