import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

class PostProfileHeader extends StatelessWidget {
  final bool isPremium;
  final String profileImageUrl;
  final String profileName;
  final String lastPosted;
  final bool isSubscribed;
  final bool showSubscribeButton;

  final VoidCallback? onTapProfile;
  final VoidCallback? onTapSubscribe;

  const PostProfileHeader({
    Key? key,
    required this.isPremium,
    required this.profileImageUrl,
    required this.profileName,
    required this.lastPosted,
    required this.isSubscribed,
    this.showSubscribeButton = true,
    this.onTapProfile,
    this.onTapSubscribe,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutGrid(
      columnSizes: [52.px, 1.fr, 48.px],
      rowSizes: [21.px, 16.px],
      children: [
        GridPlacement(
          rowStart: 0,
          rowSpan: 2,
          child: Styled.widget(
            child: Stack(
              children: [
                DefaultImageNetwork(
                  imageUrl: profileImageUrl,
                  width: 34,
                  height: 34,
                  fit: BoxFit.cover,
                ).clipRRect(all: 8).padding(horizontal: 4),
                Visibility(
                  visible: isPremium,
                  child: const DefaultImageAsset(
                    asset: Assets.premiumIconImg,
                    width: 14,
                    height: 14,
                  ).positioned(top: 0, left: 0),
                ),
              ],
            ),
          ).alignment(Alignment.centerLeft),
        ),
        Text(
          profileName,
          style: GicTextStyle.caption1.copyWith(fontWeight: FontWeight.w500),
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          lastPosted,
          style: GicTextStyle.label.copyWith(color: GicColors.black3),
        ),
        GridPlacement(
          rowStart: 0,
          rowSpan: 2,
          columnStart: 2,
          child: Visibility(
            visible: showSubscribeButton,
            child: SvgPicture.asset(
              isSubscribed ? Assets.signalSubscribed : Assets.signalSubscribe,
              width: 28,
              height: 28,
            )
                .clipRRect(all: 8)
                .padding(all: 4)
                .ripple(enable: onTapSubscribe != null)
                .gestures(onTap: onTapSubscribe)
                .alignment(Alignment.centerRight),
          ),
        )
      ],
    )
        .padding(vertical: 4)
        .ripple(enable: onTapProfile != null)
        .gestures(onTap: onTapProfile);
  }
}
