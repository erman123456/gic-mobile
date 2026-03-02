import 'package:get/get.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/subscribe_controller.dart';

class SignalSubscribeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SubscribeController(Get.find(), Get.find()));
  }
}
