import 'package:get/get.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_controller.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_personal_controller.dart';

class ProfilePersonalBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileController(profileRepo: Get.find(), supportRepo: Get.find()));
    Get.lazyPut(() => ProfilePersonalController(Get.find()));
  }
}
