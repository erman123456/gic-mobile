import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/form_master_controller.dart';

class FormMasterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FormMasterController(Get.find()));
  }
}
