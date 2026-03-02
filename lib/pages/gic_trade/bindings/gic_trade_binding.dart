import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/gic_trade_controller.dart';

class GicTradeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GicTradeController(Get.find(), Get.find()));
  }
}
