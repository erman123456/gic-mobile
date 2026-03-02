import 'package:get/get.dart';
import 'package:gic_mobile/pages/competition/presentation/controllers/dashboard_controller.dart';

class CompetitionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DashboardController(Get.find()));
  }
}
