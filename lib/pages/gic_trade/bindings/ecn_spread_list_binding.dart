import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/ecn_spread_list_controller.dart';

class EcnSpreadListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EcnSpreadListController(Get.find()));
  }
}
