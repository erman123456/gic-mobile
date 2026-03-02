import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/claim_free_nft_controller.dart';

class ClaimFreeNftBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ClaimFreeNftController(Get.find()));
  }
}