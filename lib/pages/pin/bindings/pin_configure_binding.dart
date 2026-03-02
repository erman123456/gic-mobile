import 'package:get/get.dart';
import 'package:gic_mobile/pages/pin/presentation/controllers/pin_configure_controller.dart';

class PinConfigureBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PinConfigureController(Get.find()));
  }
}
