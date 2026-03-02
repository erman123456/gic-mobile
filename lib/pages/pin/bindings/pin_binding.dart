import 'package:get/get.dart';
import 'package:gic_mobile/pages/pin/presentation/controllers/pin_controller.dart';

class PinBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PinController(Get.find()));
  }
}
