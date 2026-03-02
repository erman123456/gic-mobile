import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/request_ecn_form_controller.dart';

class EcnFormBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RequestEcnFormController(Get.find()));
  }
}
