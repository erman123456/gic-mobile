import 'package:get/get.dart';
import 'package:gic_mobile/pages/main/presentation/controllers/main_controllers.dart';

class MainBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(MainController(), permanent: true);
  }
}
