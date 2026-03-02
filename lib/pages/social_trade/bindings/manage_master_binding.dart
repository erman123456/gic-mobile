import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/manage_master_controller.dart';

class ManageMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => ManageMasterController(repo: Get.find()),
    );
  }
}
