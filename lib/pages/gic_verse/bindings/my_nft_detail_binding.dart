import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/my_nft_detail_controller.dart';

class MyNftDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MyNftDetailController(Get.find()));
  }
}
