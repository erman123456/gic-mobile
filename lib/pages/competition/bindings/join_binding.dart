import 'package:get/get.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/join_controller.dart';

class JoinBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => JoinController(Get.find()));
  }
}
