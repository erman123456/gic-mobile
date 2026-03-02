import 'package:get/get.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/reset_equity_controller.dart';

class ResetEquityBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ResetEquityController(Get.find()));
  }
}
