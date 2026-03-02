import 'package:get/get.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_setting_controller.dart';

class ProfileSettingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileSettingController(settingRepo: Get.find()));
  }
}
