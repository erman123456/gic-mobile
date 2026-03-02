import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/response_update_fee_controller.dart';

class ResponseUpdateFeeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ResponseUpdateFeeController(Get.find()));
  }
}
