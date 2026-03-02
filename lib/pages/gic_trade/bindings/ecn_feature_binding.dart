import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/request_ecn_controller.dart';

class EcnFeatureBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RequestEcnController(Get.find()));
  }
}