import 'package:get/get.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_update_fee_response_controller.dart';

class ProviderUpdateFeeResponseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProviderUpdateFeeResponseController(Get.find()));
  }
}
