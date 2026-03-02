import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/gic_trade_request_controller.dart';

class GicTradeRequestBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GicTradeRequestController(Get.find()));
  }
}
