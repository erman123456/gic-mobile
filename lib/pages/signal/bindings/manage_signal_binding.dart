import 'package:get/get.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/manage_signal_controller.dart';

class ManageSignalBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ManageSignalController(Get.find()));
  }
}
