import 'package:get/get.dart';
import 'package:gic_mobile/pages/bridge/presentation/controllers/bridge_controller.dart';

class BridgeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BridgeController(Get.find(), Get.find()));
  }
}
