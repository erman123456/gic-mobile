import 'package:get/get.dart';
import 'package:gic_mobile/pages/affiliate/presentation/controllers/affiliate_detail_controller.dart';

class AffiliateDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => AffiliateDetailController(Get.find()),
    );
  }
}
