import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/detail_gic_verse_controller.dart';

class DetailGicVerseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DetailGicVerseController(Get.find()));
  }
}