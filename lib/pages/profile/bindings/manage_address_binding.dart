import 'package:get/get.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/manage_address_controller.dart';

class ManageAddressBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ManageAddressController(Get.find()));
  }
}