import 'package:get/get.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_bank_account_controller.dart';

import 'package:gic_mobile/pages/profile/presentation/controllers/profile_controller.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_device_controller.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_password_controller.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ProfileController(profileRepo: Get.find(), supportRepo: Get.find(), ), permanent: true);
  }
}

class BankAccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileBankAccountController(repo: Get.find()));
  }
}

class ProfileDeviceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileDeviceController(Get.find()));
  }
}

class ProfilePasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfilePasswordController(Get.find()));
  }
}
