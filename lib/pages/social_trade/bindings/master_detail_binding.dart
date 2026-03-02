import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/master_detail_controller.dart';

class MasterDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MasterDetailController(Get.find(), Get.find()));
  }
}
