import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/social_trade_controller.dart';

class SocialTradeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SocialTradeController(Get.find()));
  }
}
