import 'package:get/get.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_update_fee_confirmation_controller.dart';

class ProviderUpdateFeeConfirmationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProviderUpdateFeeConfirmationController(Get.find(), Get.find()));
  }
}
