import 'package:get/get.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_master_controller.dart';

class SignalProviderMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProviderMasterController(Get.find()));
  }
}
