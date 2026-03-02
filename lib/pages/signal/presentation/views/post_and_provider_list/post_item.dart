import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/domain/entity/post_entity.dart';
import 'package:gic_mobile/pages/signal/presentation/views/post_detail/post_action_button.dart';
import 'package:gic_mobile/pages/signal/presentation/views/post_detail/post_image.dart';
import 'package:gic_mobile/pages/signal/presentation/views/post_detail/post_profile_header.dart';
import 'package:gic_mobile/pages/signal/presentation/views/post_detail/post_title.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:jiffy/jiffy.dart';
import 'package:styled_widget/styled_widget.dart';

class PostItem extends StatelessWidget {
  final PostEntityItem? postEntityItem;

  final VoidCallback? onTapSubscribe;
  final VoidCallback? onTapLike;
  final VoidCallback? onTapShare;

  const PostItem(
    this.postEntityItem, {
    Key? key,
    this.onTapSubscribe,
    this.onTapLike,
    this.onTapShare,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final data = postEntityItem;
    if (data == null) {
      return const DefaultShimmer(height: 450);
    }

    final signalProvider = data.signalProvider;
    final canSubscribe = signalProvider != null &&
        !signalProvider.isSubscribed &&
        !signalProvider.isProviderOwner;

    return Column(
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
        ).padding(vertical: 8, horizontal: 16),
        const Divider(color: GicColors.black5, thickness: 1, height: 2),
        PostProfileHeader(
          isPremium: signalProvider!.signalProviderType.id != 1,
          profileImageUrl: signalProvider.displayImage,
          profileName: signalProvider.name,
          lastPosted: Jiffy(data.updatedAt).fromNow(),
          isSubscribed: signalProvider.isSubscribed,
          showSubscribeButton: !signalProvider.isProviderOwner,
          onTapSubscribe: canSubscribe ? onTapSubscribe : null,
          onTapProfile: () {
            if (signalProvider.isProviderOwner) {
              SignalRoutes.goToProviderMasterDetail(
                signalProvider.id.toString(),
              );
            } else {
              SignalRoutes.goToProvider(signalProvider.id.toString());
            }
          },
        ).padding(horizontal: 16),
        _content(data),
        _actionButton(data).padding(vertical: 8),
      ],
    );
  }

  Widget _content(PostEntityItem data) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PostImage(
          imageUrl: data.signalImageThumbnail,
          openPrice: data.signalOpenPosition.toPriceFormat(),
          takeProfit: data.signalTakeProfit.toPriceFormat(),
          stopLoss: data.signalStopLoss.toPriceFormat(),
          onImageTap: () => SignalRoutes.goToPostDetail(data.id.toString()),
        ).padding(horizontal: 16),
        const SizedBox(height: 8),
        Text(
          data.signalBody,
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ).padding(horizontal: 16),
      ],
    ).padding(vertical: 8);
  }

  Widget _actionButton(PostEntityItem data) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        PostActionButtonIcon(
          iconAsset: data.isLiked
              ? Assets.curvedIconlyHeartFill
              : Assets.curvedIconlyHeart,
          label: data.totalLikes.toString(),
          onTap: onTapLike,
        ),
        PostActionButtonIcon(
          iconAsset: Assets.curvedIconlyChat,
          label: data.totalComments.toString(),
          onTap: () => SignalRoutes.goToCommentSignal(data.id.toString()),
        ),
        PostActionButtonIcon(
          iconAsset: Assets.curvedIconlyArrowLeft2,
          label: data.totalShares.toString(),
          onTap: onTapShare,
        ),
      ],
    );
  }
}
