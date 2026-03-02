import 'package:get/get.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/delete_account_controller.dart';

class DeleteAccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DeleteAccountController(Get.find()));
  }
}