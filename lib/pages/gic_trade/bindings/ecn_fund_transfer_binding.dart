import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_trade/presentation/controllers/ecn_fund_transfer_controller.dart';

class EcnFundTransferBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EcnFundTransferController(Get.find(), Get.find(), Get.find()));
  }
}
