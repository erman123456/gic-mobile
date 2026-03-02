import 'package:get/get.dart';
import 'package:gic_mobile/pages/voucher_p2p/presentation/controllers/voucher_p2p_controller.dart';

class VoucherP2pBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VoucherP2pController(Get.find()));
  }
}
