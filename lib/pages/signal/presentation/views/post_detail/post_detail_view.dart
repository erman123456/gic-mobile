import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/post_detail_controller.dart';
import 'package:gic_mobile/pages/signal/presentation/views/post_detail/post_image.dart';
import 'package:gic_mobile/pages/signal/presentation/views/post_detail/post_title.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:jiffy/jiffy.dart';
import 'package:styled_widget/styled_widget.dart';

import 'post_action_button.dart';
import 'post_profile_header.dart';

class PostDetailView extends GetView<PostDetailController> {
  const PostDetailView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: 'Signal Trading'.tr),
      body: _buildBody().safeArea(),
      bottomNavigationBar: _bottomAction().safeArea(),
    );
  }

  Widget _buildBody() {
    return Obx(() {
      final data = controller.detailPost.value;

      if (controller.isLoading.value || data == null) {
        return const Center(child: CircularProgressIndicator());
      }

      final signalProvider = data.signalProvider;
      final canSubscribe = signalProvider != null &&
          !signalProvider.isSubscribed &&
          !signalProvider.isProviderOwner;

      return SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PostTitle(
              title: data.signalTitle,
              idStatus: data.signalType.id,
              nameStatus: data.signalType.name,
              pair: data.signalPair.name,
              showExecutedCount: data.totalExecuted >= 1,
              executionCount: 'signal.executedCount'.trParams({
                'count': data.totalExecuted.toString(),
              }),
            ),
            const SizedBox(height: 8),
            const Divider(color: GicColors.black5, thickness: 1, height: 2),
            PostProfileHeader(
              isPremium: signalProvider!.signalProviderType.id != 1,
              profileImageUrl: signalProvider.displayImage,
              profileName: signalProvider.name,
              lastPosted: Jiffy(data.updatedAt).fromNow(),
              isSubscribed: signalProvider.isSubscribed,
              showSubscribeButton: !signalProvider.isProviderOwner,
              onTapSubscribe:
                  canSubscribe ? () => controller.onTapSubscribe() : null,
            ),
            const SizedBox(height: 8),
            PostImage(
              imageUrl: data.signalImageThumbnail,
              openPrice: data.signalOpenPosition.toPriceFormat(),
              takeProfit: data.signalTakeProfit.toPriceFormat(),
              stopLoss: data.signalStopLoss.toPriceFormat(),
              onImageTap: () => showImagePreview(data.signalImageThumbnail),
            ),
            const SizedBox(height: 8),
            Flexible(
              child: Text(
                data.signalBody,
                style: GicTextStyle.body5.copyWith(color: GicColors.black2),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ).padding(
          horizontal: Dimens.horizontalPadding,
          vertical: Dimens.verticalPadding,
        ),
      );
    });
  }

  Widget _bottomAction() {
    return Obx(() {
      final data = controller.detailPost.value;

      if (controller.isLoading.value || data == null) {
        return const Center(child: CircularProgressIndicator());
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(color: GicColors.black5, thickness: 1, height: 2),
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              PostActionButtonIcon(
                iconAsset: data.isLiked
                    ? Assets.curvedIconlyHeartFill
                    : Assets.curvedIconlyHeart,
                label: data.totalLikes.toString(),
                onTap: () => controller.likeToggle(data.id),
              ),
              PostActionButtonIcon(
                iconAsset: Assets.curvedIconlyChat,
                label: data.totalComments.toString(),
                onTap: () => SignalRoutes.goToCommentSignal(data.id.toString()),
              ),
              PostActionButtonIcon(
                iconAsset: Assets.curvedIconlyArrowLeft2,
                label: data.totalShares.toString(),
                onTap: () => controller.shareChosen(data),
              ),
            ],
          ),
          const Divider(color: GicColors.black5, thickness: 1, height: 2),
          const SizedBox(height: 8),
          Visibility(
            visible: data.totalExecuted >= 1,
            child: Text(
              'signal.executedCount'
                  .trParams({'count': data.totalExecuted.toString()}),
              style: GicTextStyle.label.copyWith(color: GicColors.orange1),
            ),
          ),
          const SizedBox(height: 2),
          DefaultSubmitButton(
            label: 'signal.tradeNow'.tr,
            onTap: () => SignalRoutes.goToExecuteSignal(data.id.toString()),
          ),
        ],
      );
    });
  }
}
