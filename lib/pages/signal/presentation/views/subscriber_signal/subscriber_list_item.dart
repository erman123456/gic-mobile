import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/domain/entity/followed_provider_entity.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:jiffy/jiffy.dart';
import 'package:styled_widget/styled_widget.dart';

class SubscriberListItem extends StatelessWidget {
  const SubscriberListItem({
    Key? key,
    required this.item,
  }) : super(key: key);

  final FollowedProviderEntity item;
  static final labelTextStyle =
      GicTextStyle.label.copyWith(color: GicColors.black3);
  static final valueTextStyle = GicTextStyle.label;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          DefaultImageNetwork(
            imageUrl: item.member.profilePhotoPath,
            width: 32,
            height: 32,
            fit: BoxFit.cover,
          ).clipRRect(all: 8).padding(right: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    item.member.firstName,
                    style: GicTextStyle.caption1,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              _buildInfo(),
            ],
          ).expanded(),
          const VerticalDivider(color: GicColors.black5, thickness: 2),
          _buildFee(
            item.signalProviderCharge.toDouble(),
          ).width(90),
        ],
      ),
    ).padding(horizontal: Dimens.horizontalPadding);
  }

  Widget _buildFee(subscribeFee) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          '$subscribeFee GICT',
          textAlign: TextAlign.center,
          style: GicTextStyle.caption1.copyWith(
            color: GicColors.green,
          ),
        ),
        Text(
          'Subscribe Fee'.tr,
          style: GicTextStyle.label.copyWith(color: GicColors.black3),
        ),
      ],
    );
  }

  Table _buildInfo() {
    final date = Jiffy(item.lastSubscribeAt.toString()).yMMMd;
    return Table(
      columnWidths: const <int, TableColumnWidth>{
        0: IntrinsicColumnWidth(),
        1: FixedColumnWidth(16),
        2: FlexColumnWidth(),
      },
      children: [
        // TableRow(
        //   children: [
        //     Text('signal.signalFollowed'.tr, style: labelTextStyle),
        //     const SizedBox.shrink(),
        //     Text(item.signalProvider.signal.toString(), style: valueTextStyle),
        //   ],
        // ),
        TableRow(
          children: [
            Text('label.followingSince'.tr, style: labelTextStyle),
            const SizedBox.shrink(),
            Text(date, style: valueTextStyle),
          ],
        ),
      ],
    );
  }
}
