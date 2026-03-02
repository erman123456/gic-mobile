import 'package:get/get.dart';
import 'package:gic_mobile/pages/withdraw/presentation/controllers/withdraw_controller.dart';

class WithdrawBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => WithdrawController(Get.find(), Get.find()));
  }
}
