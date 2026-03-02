import 'package:get/get.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/my_account_controller.dart';

class MyAccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MyAccountController(Get.find()));
  }
}
