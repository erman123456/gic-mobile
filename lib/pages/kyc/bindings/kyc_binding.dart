import 'package:get/get.dart';
import 'package:gic_mobile/pages/kyc/presentation/controllers/kyc_controller.dart';

class KycBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => KycController(Get.find()));
  }
}
