import 'package:get/get.dart';
import 'package:gic_mobile/pages/webinar/presentation/controllers/webinar_activities_controller.dart';

class WebinarActivitiesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WebinarActivitiesController>(
        () => WebinarActivitiesController(Get.find()));
  }
}
