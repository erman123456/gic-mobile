import 'package:get/get.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/post_comment_controller.dart';

class SignalPostCommentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PostCommentController(Get.find()));
  }
}
