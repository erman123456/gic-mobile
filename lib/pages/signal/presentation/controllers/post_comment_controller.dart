import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/signal/data/signal_repo.dart';
import 'package:gic_mobile/pages/signal/domain/entity/post_comment_entity.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';

class PostCommentController extends GetxController {
  late String idPost;

  final String currentUserPhoto = UserInfoUtils().image ?? '';

  final formKey = GlobalKey<FormState>();
  final commentCtrl = TextEditingController();
  final isLoadingSend = false.obs;
  final canSendComment = false.obs;

  final isLoadingDelete = false.obs;

  late RefreshControllerHelper<PostCommentEntity> commentRefreshCtrl =
      RefreshControllerHelper<PostCommentEntity>(loadList: (int page) async {
    return repo.getComment(
      id: int.parse(idPost),
      page: page,
      limit: 10,
    );
  });

  final ISignalRepository repo;

  PostCommentController(this.repo);

  @override
  void onInit() {
    idPost = SignalRoutes.getIdPost() ?? '';

    if (idPost.isEmpty) {
      Get.back();
      return;
    }

    super.onInit();
  }

  Future<void> onTapSend() async {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_gic_signal_comment');

    isLoadingSend.value = true;
    final res = await repo.commentPost(
      postId: idPost,
      comment: commentCtrl.text,
    );
    isLoadingSend.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        commentCtrl.text = '';
        commentRefreshCtrl.requestRefresh();
      },
    );
  }

  Future<void> onTapDelete(String commentId) async {
    showConfirmationDialog(
      title: 'signal.comment.deleteConfirm.title'.tr,
      bodyText: 'signal.comment.deleteConfirm.body'.tr,
      isLoadingConfirm: isLoadingDelete,
      onTapConfirm: () async {
        isLoadingDelete.value = true;
        final res = await repo.commentDelete(commentId: commentId);
        isLoadingDelete.value = false;

        res.fold(
          (l) => errorSnackbar(l),
          (r) {
            commentRefreshCtrl.requestRefresh();
            // close dialog
            Get.back();
          },
        );
      },
    );
  }
}
