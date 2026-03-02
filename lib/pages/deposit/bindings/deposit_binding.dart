import 'package:get/get.dart';
import 'package:gic_mobile/pages/deposit/presentation/controllers/deposit_controller.dart';

class DepositBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DepositController(Get.find(), Get.find()));
  }
}
