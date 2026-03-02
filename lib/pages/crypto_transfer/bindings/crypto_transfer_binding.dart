import 'package:get/get.dart';
import 'package:gic_mobile/pages/crypto_transfer/presentation/controllers/crypto_transfer_controller.dart';

class CryptoTransferBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CryptoTransferController(Get.find(), Get.find(), Get.find()));
  }
}
