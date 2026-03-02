import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/controllers/transfer_nft_controller.dart';

class TransferNftBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TransferNftController(Get.find()));
  }
}