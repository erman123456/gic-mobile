import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/follower_list_entity.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:get/get.dart';

class FollowerListTile extends StatelessWidget {
  const FollowerListTile({
    Key? key,
    required this.item,
  }) : super(key: key);

  final FollowerListEntity item;

  static final labelTextStyle =
      GicTextStyle.label.copyWith(color: GicColors.black3);
  static final valueTextStyle = GicTextStyle.label;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          DefaultImageNetwork(imageUrl: item.image, width: 36, height: 36)
              .clipRRect(all: 6)
              .alignment(Alignment.topCenter),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    Utils.censorEmail(item.followerEmail),
                    style: GicTextStyle.caption1,
                  ).marginOnly(bottom: 4),
                ],
              ),
              const SizedBox(height: 4),
              _buildInfo(),
            ],
          ).expanded(),
          const VerticalDivider(color: GicColors.black5, thickness: 2),
          _buildFee().width(90),
        ],
      ),
    ).padding(horizontal: Dimens.horizontalPadding);
  }

  Widget _buildFee() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          item.subscribeAmount,
          textAlign: TextAlign.center,
          style: GicTextStyle.caption1.copyWith(
            color: GicColors.green,
          ),
        ),
        Text(
          item.subscribeType,
          style: GicTextStyle.label.copyWith(color: GicColors.black3),
        ),
      ],
    );
  }

  Table _buildInfo() {
    return Table(
      columnWidths: const <int, TableColumnWidth>{
        0: IntrinsicColumnWidth(),
        1: FixedColumnWidth(16),
        2: FlexColumnWidth(),
      },
      children: [
        TableRow(
          children: [
            Text('socialTrade.followingList.option'.tr, style: labelTextStyle),
            const SizedBox.shrink(),
            Text(item.smFollowMethodName, style: valueTextStyle),
          ],
        ),
        TableRow(
          children: [
            Text('label.following'.tr, style: labelTextStyle),
            const SizedBox.shrink(),
            Text(item.masterAccountName, style: valueTextStyle),
          ],
        ),
      ],
    );
  }
}
