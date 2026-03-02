import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/history_following_list_controller.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/master_detail_controller.dart';

class HistoryFollowingListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HistoryFollowingListController(Get.find()));
    Get.lazyPut(() => MasterDetailController(Get.find(), Get.find()));
  }
}
