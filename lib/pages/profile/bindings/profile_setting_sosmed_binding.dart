import 'package:get/get.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_setting_sosmed_controller.dart';

class ProfileSettingSosmedBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileSettingSosmedController(Get.find()));
  }
}
