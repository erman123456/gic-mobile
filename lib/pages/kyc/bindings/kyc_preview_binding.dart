import 'package:get/get.dart';
import 'package:gic_mobile/pages/kyc/presentation/controllers/kyc_preview_controller.dart';

class KycPreviewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => KycPreviewController(Get.find()));
  }
}
