import 'package:get/get.dart';
import 'package:gic_mobile/pages/webinar/presentation/controllers/webinar_controller.dart';

class WebinarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => WebinarController(Get.find()));
  }
}
