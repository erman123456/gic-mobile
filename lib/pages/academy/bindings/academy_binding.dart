import 'package:get/get.dart';
import 'package:gic_mobile/pages/academy/presentation/controller/academy_controller.dart';
import 'package:gic_mobile/pages/academy/presentation/controller/academy_post_controller.dart';
import 'package:gic_mobile/pages/academy/presentation/controller/activities_controller.dart';
import 'package:gic_mobile/pages/academy/presentation/controller/card_class_controller.dart';
import 'package:gic_mobile/pages/academy/presentation/controller/class_register_controller.dart';

class AcademyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
          () =>
          AcademyController(
            Get.find(),
            Get.find(),
          ),
    );
    Get.lazyPut(() => CardClassController(academyRepo: Get.find()));
    Get.lazyPut(() => ClassRegisterController(academyRepo: Get.find()));
    Get.lazyPut(() => AcademyPostController(postRepo: Get.find()));
    Get.lazyPut(() => ActivitiesController(academyRepo: Get.find(), webinarRepo: Get.find()));
    }
}
