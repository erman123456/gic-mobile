import 'package:get/get.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_detail_controller.dart';

class SignalProviderBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProviderDetailController(Get.find()));
  }
}
