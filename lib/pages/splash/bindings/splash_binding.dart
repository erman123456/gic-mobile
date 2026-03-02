import 'package:get/get.dart';
import 'package:gic_mobile/pages/splash/presentation/controllers/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SplashController(Get.find()));
  }
}
