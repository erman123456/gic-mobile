import 'package:get/get.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/execute_signal_controller.dart';

class ExecuteSignalBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ExecuteSignalController(Get.find()));
  }
}
