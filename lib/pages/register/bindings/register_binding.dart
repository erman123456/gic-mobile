import 'package:get/get.dart';
import 'package:gic_mobile/pages/register/presentation/controllers/register_controller.dart';

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RegisterController(Get.find()));
  }
}
