import 'package:get/get.dart';
import 'package:gic_mobile/pages/register/presentation/controllers/otp_verification_controller.dart';

class OtpVerificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => OtpVerificationController(registerRepo: Get.find()),
    );
  }
}
