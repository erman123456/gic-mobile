import 'package:get/get.dart';
import 'package:gic_mobile/pages/affiliate/presentation/controllers/register_ib_controller.dart';

class RegisterIbBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RegisterIbController(Get.find()));
  }
}
