import 'package:get/get.dart';
import 'package:gic_mobile/pages/affiliate/presentation/controllers/affiliate_downline_history_controller.dart';

class AffiliateDownlineHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AffiliateDownlineHistoryController(Get.find()));
  }
}
