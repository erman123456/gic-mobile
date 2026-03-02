import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/payment_controller.dart';

class PaymentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PaymentController(Get.find()));
  }
}