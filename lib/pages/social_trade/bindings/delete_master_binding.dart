import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/delete_master_controller.dart';

class DeleteMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DeleteMasterController(Get.find()));
  }
}
