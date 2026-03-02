import 'package:get/get.dart';
import 'package:gic_mobile/pages/forex_calendar/presentation/controllers/forex_calendar_controller.dart';

class ForexCalendarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ForexCalendarController(Get.find()));
  }
}
