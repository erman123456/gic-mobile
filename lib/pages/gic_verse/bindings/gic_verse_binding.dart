import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/gic_verse_controller.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/my_nft_controller.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/nft_store_controller.dart';

class GicVerseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GicVerseController(Get.find()));
    Get.lazyPut(() => NftStoreController(Get.find()));
    Get.lazyPut(() => MyNftController(Get.find()));
  }
}
