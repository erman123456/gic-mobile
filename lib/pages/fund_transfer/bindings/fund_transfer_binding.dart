import 'package:get/get.dart';
import 'package:gic_mobile/pages/fund_transfer/presentation/controllers/fund_transfer_controller.dart';

class FundTransferBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FundTransferController(Get.find(), Get.find()));
  }
}
