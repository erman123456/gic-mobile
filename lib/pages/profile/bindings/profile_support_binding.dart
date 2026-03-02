import 'package:get/get.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_support_controller.dart';

class ProfileSupportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileSupportController(supportRepo: Get.find()));
  }
}
