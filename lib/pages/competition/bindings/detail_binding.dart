import 'package:get/get.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/detail_controller.dart';

class DetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DetailController(Get.find()));
  }
}
