import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/master_list_entity.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

class MasterListItem extends StatelessWidget {
  final MasterListItemEntity masterItem;
  final bool showGain;
  final VoidCallback? onTap;

  const MasterListItem({
    Key? key,
    required this.masterItem,
    this.showGain = true,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final gainIsPositive = masterItem.gain.contains('+');
    final gainColor = gainIsPositive ? GicColors.green : GicColors.red;

    return LayoutGrid(
      areas: '''
      img   name    gainLabel
      img   name    gainValue
      ''',
      columnSizes: [45.px, 1.fr, 92.px],
      rowSizes: [12.px, 18.px],
      children: [
        Styled.widget(
          child: DefaultImageNetwork(
            imageUrl: masterItem.image,
            width: 32,
            height: 32,
            fit: BoxFit.cover,
          ),
        ).clipRRect(all: 21).alignment(Alignment.centerLeft).inGridArea('img'),
        Text(
          masterItem.name,
          style: GicTextStyle.caption1.copyWith(
            color: GicColors.black2,
          ),
        ).alignment(Alignment.centerLeft).inGridArea('name'),
        Visibility(
          visible: showGain,
          child: Text(
            'socialTrade.gain'.tr,
            style: GicTextStyle.caption2.copyWith(color: GicColors.black3),
          ),
        ).alignment(Alignment.center).inGridArea('gainLabel'),
        Visibility(
          visible: showGain,
          child: Text(
            masterItem.gain,
            style: GicTextStyle.body2.copyWith(color: gainColor),
          ),
        ).alignment(Alignment.center).inGridArea('gainValue'),
      ],
    ).padding(left: 14, right: 0, vertical: 6).ripple().gestures(onTap: onTap);
  }
}
