import 'package:get/get.dart';
import 'package:gic_mobile/pages/affiliate/presentation/controllers/affiliate_controller.dart';
import 'package:gic_mobile/pages/affiliate/presentation/controllers/component_affiliate_controller.dart';
import 'package:gic_mobile/pages/affiliate/presentation/controllers/component_rank_controller.dart';

class AffiliateBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => AffiliateController(Get.find(), Get.find()),
    );

    Get.lazyPut(
      () => ComponentAffiliateController(
          affiliateRepo: Get.find(), faqRepo: Get.find()),
    );

    Get.lazyPut(
      () => ComponentRankController(
          affiliateRepo: Get.find(), faqRepo: Get.find()),
    );
  }
}
