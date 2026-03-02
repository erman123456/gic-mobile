import 'package:get/get.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/add_edit_address_controller.dart';

class AddEditAddressBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AddEditAddressController(Get.find()));
  }
}