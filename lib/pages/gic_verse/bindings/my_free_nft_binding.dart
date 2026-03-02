import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/my_free_nft_controller.dart';

class MyFreeNftBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MyFreeNftController(Get.find()));
  }
}
