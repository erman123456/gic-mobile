import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/history_following_list_entity.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

class HistoryListTile extends StatelessWidget {
  final HistoryFollowingListEntity item;
  final Widget btnAction;

  const HistoryListTile({
    Key? key,
    required this.btnAction,
    required this.item,
  }) : super(key: key);

  static final labelTextStyle =
      GicTextStyle.label.copyWith(color: GicColors.black3);
  static final valueTextStyle = GicTextStyle.label;

  @override
  Widget build(BuildContext context) {
    return [
      [
        DefaultImageNetwork(imageUrl: item.image, width: 36, height: 36)
            .clipRRect(all: 6)
            .alignment(Alignment.topCenter),
        const SizedBox(width: 16),
        Text(
          item.masterAccountName,
          style: GicTextStyle.caption1,
        ).marginOnly(bottom: 4),
        Visibility(
          visible: item.isVerified,
          child: SvgPicture.asset(Assets.blueCheck).padding(horizontal: 8),
        ),
      ].toRow(),
      const Divider(
        thickness: 1,
        color: GicColors.black4,
      ).padding(bottom: 4),
      _buildInfo(),
    ]
        .toColumn(
          crossAxisAlignment: CrossAxisAlignment.start,
        )
        .padding(
            horizontal: Dimens.horizontalPadding,
            vertical: Dimens.verticalPadding)
        .decorated(
          color: GicColors.black5,
          borderRadius: BorderRadius.circular(8),
        )
        .padding(horizontal: Dimens.horizontalPadding);
  }

  Widget _buildInfo() {
    return [
      [
        Text('socialTrade.followingList.option'.tr, style: labelTextStyle),
        Text('socialTrade.followingList.method'.tr, style: labelTextStyle),
      ]
          .toColumn(crossAxisAlignment: CrossAxisAlignment.start)
          .padding(right: 16),
      [
        Text(item.smFollowMethodName, style: valueTextStyle),
        Text(item.followType, style: valueTextStyle),
      ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
      const Spacer(),
      btnAction,
    ].toRow();
  }

  Color gainTextColor(String? value) {
    return (value ?? '').isNegative() ? GicColors.red : GicColors.green;
  }
}
