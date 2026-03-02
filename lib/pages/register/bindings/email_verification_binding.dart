import 'package:get/get.dart';
import 'package:gic_mobile/pages/register/presentation/controllers/email_verification_controller.dart';

class EmailVerificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EmailVerificationController(Get.find()));
  }
}
