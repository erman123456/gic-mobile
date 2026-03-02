import 'package:get/get.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/history_controller.dart';

class HistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HistoryController(Get.find()));
  }
}
