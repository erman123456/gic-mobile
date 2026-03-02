import 'package:get/get.dart';
import 'package:gic_mobile/pages/exchange/presentation/controllers/exchange_controller.dart';

class ExchangeBinging extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ExchangeController(Get.find()));
  }
}
