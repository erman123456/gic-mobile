import 'package:get/get.dart';
import 'package:gic_mobile/pages/wallet/presentation/controllers/wallet_controller.dart';

class WalletBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(WalletController(Get.find()), permanent: true);
  }
}
