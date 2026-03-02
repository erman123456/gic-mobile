import 'package:get/get.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_delete_controller.dart';

class SignalProviderDeleteBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProviderDeleteController(Get.find()));
  }
}
