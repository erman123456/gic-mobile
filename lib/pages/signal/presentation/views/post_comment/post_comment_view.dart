import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/domain/entity/post_comment_entity.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/post_comment_controller.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:jiffy/jiffy.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:styled_widget/styled_widget.dart';

class PostCommentView extends GetView<PostCommentController> {
  const PostCommentView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'label.comment'.tr),
      body: Stack(
        children: [
          _buildBody().safeArea().padding(bottom: 54),
          _buildInputComment().alignment(Alignment.bottomCenter),
        ],
      ),
    );
  }

  Widget _buildBody() {
    final commentRefreshCtrl = controller.commentRefreshCtrl;
    return SmartRefresher(
      key: commentRefreshCtrl.globalKey,
      controller: commentRefreshCtrl.refreshCtrl,
      enablePullUp: true,
      enablePullDown: true,
      onLoading: () => commentRefreshCtrl.loadMore(),
      onRefresh: () => commentRefreshCtrl.refresh(),
      child: Obx(() {
        if (commentRefreshCtrl.itemList.isEmpty &&
            !commentRefreshCtrl.refreshCtrl.isLoading &&
            !commentRefreshCtrl.refreshCtrl.isRefresh) {
          return PageBlankView(
            title: 'openTrade.nothing.title'.tr,
            subTitle: 'openTrade.nothing.subTitle'.tr,
            imageSvg: Assets.panaIllustTexting,
            width: 200,
            height: 200,
          ).center();
        }

        return ListView.separated(
          physics: const ClampingScrollPhysics(),
          shrinkWrap: true,
          itemCount: commentRefreshCtrl.itemList.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (_, i) {
            final currItem = commentRefreshCtrl.itemList[i];
            return _commentItem(currItem).padding(horizontal: 16, vertical: 8);
          },
        );
      }),
    );
  }

  Widget _commentItem(PostCommentEntity currItem) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DefaultImageNetwork(
          imageUrl: currItem.member.profilePhotoPath,
          height: 32,
          width: 32,
        ).clipRRect(all: 8.0),
        const SizedBox(width: 16),
        LayoutGrid(
          columnSizes: [.7.sw.px],
          rowSizes: [21.px, auto],
          children: [
            [
              Text(
                currItem.member.fullName,
                style: GicTextStyle.body4,
                overflow: TextOverflow.ellipsis,
              ).flexible(),
              const SizedBox(width: 5, height: 5)
                  .backgroundColor(GicColors.black4)
                  .clipOval()
                  .padding(horizontal: 4),
              Text(
                Jiffy(currItem.createdAt).fromNow(),
                style: GicTextStyle.caption2.copyWith(color: GicColors.black3),
              ).flexible()
            ]
                .toRow(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                )
                .height(21),
            Text(
              currItem.commentBody,
              style: GicTextStyle.label,
            ).opacity(currItem.deletedAt == null ? 1 : .5),
          ],
        )
            .padding(horizontal: 16, vertical: 8)
            .decorated(
                color: GicColors.black5,
                borderRadius: const BorderRadius.all(Radius.circular(8)))
            .expanded(),
        Visibility(
          visible: currItem.isCanDelete,
          child: IconButton(
            constraints: const BoxConstraints(maxWidth: 64, maxHeight: 64),
            padding: EdgeInsets.zero,
            icon: SvgPicture.asset(
              Assets.lIconlyDelete,
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(GicColors.black3, BlendMode.srcIn),
            ),
            onPressed: () => controller.onTapDelete(currItem.id.toString()),
          ).paddingOnly(left: 8),
        ),
      ],
    );
  }

  Widget _buildInputComment() {
    return Material(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          DefaultImageNetwork(
            imageUrl: controller.currentUserPhoto,
            height: 32,
            width: 32,
          ).clipRRect(all: 8.0),
          const SizedBox(width: 16),
          Form(
            key: controller.formKey,
            onChanged: () {
              controller.canSendComment.value =
                  controller.commentCtrl.text.isNotEmpty;
            },
            child: TextFormField(
              controller: controller.commentCtrl,
              minLines: 1,
              maxLines: 2,
              decoration: InputDecoration(
                border: InputBorder.none,
                disabledBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                hintText: 'label.commentWrite'.tr,
              ),
            ).flexible(),
          ),
          const SizedBox(width: 8),
          Obx(() {
            if (controller.isLoadingSend.isTrue) {
              return IconButton(
                onPressed: null,
                icon: const CircularProgressIndicator()
                    .constrained(width: 24, height: 24),
              );
            }

            return IconButton(
              onPressed: controller.canSendComment.isTrue
                  ? () => controller.onTapSend()
                  : null,
              icon: SvgPicture.asset(Assets.lIconlySendStraight),
            ).opacity(controller.canSendComment.isTrue ? 1 : .5);
          }),
        ],
      )
          .padding(left: 16, right: 8, vertical: 4)
          .border(top: 1, color: GicColors.black5)
          .constrained(maxHeight: 102),
    ).safeArea();
  }
}
