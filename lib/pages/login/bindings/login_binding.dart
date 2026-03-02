import 'package:get/get.dart';
import 'package:gic_mobile/pages/login/presentation/controllers/login_controllers.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginController(Get.find()));
  }
}
