import 'package:get/get.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/signal_controller.dart';

class SignalBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SignalController(Get.find()));
  }
}
