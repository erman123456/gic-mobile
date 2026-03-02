import 'package:get/get.dart';
import 'package:gic_mobile/pages/home/presentation/controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(HomeController(homeRepo: Get.find()), permanent: true);
  }
}
