import 'package:get/get.dart';

import 'package:gic_mobile/pages/profile/presentation/controllers/profile_community_controller.dart';

class ProfileCommunityBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileCommunityController(Get.find()));
  }
}
