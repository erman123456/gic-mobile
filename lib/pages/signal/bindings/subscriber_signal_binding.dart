import 'package:get/get.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/subscriber_signal_controller.dart';

class SubscriberSignalBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SubscriberSignalController(Get.find()));
  }
}
