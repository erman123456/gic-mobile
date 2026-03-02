import 'package:get/get.dart';
import 'package:gic_mobile/pages/onboarding/presentation/controllers/onboarding_controller.dart';

class OnboardingBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => OnboardingController(Get.find()));
  }
}
