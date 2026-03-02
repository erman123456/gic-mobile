import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/my_free_nft_detail_controller.dart';

class MyFreeNftDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MyFreeNftDetailController(Get.find()));
  }
}
