import 'package:get/get.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/post_detail_controller.dart';

class SignalPostBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PostDetailController(Get.find()));
  }
}
