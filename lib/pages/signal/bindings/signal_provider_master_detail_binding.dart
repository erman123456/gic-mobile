import 'package:get/get.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_detail_controller.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/provider_master_detail_controller.dart';

class SignalProviderMasterDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProviderMasterDetailController(Get.find()));
    Get.lazyPut(() => ProviderDetailController(Get.find()));
  }
}
