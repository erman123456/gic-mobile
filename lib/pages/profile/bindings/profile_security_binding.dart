import 'package:get/get.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_security_controller.dart';

class ProfileSecurityBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileSecurityController(securityRepo: Get.find()));
  }
}
