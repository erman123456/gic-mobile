import 'package:flutter/material.dart' hide VerticalDivider;
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/domain/entity/post_entity.dart';
import 'package:gic_mobile/shared/extension_function.dart';
import 'package:gic_mobile/shared/widget/sell_buy_widget.dart';
import 'package:styled_widget/styled_widget.dart';

class ActivityItem extends StatelessWidget {
  final smallLabel = GicTextStyle.label.copyWith(
    fontSize: 8,
    color: GicColors.black3,
  );

  final PostEntityItem item;

  ActivityItem(this.item, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flexible(
          child: Text(
            item.signalTitle,
            style: GicTextStyle.h6,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.start,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            SellBuyWidget(id: item.signalType.id, name: item.signalType.name),
            const SizedBox(width: 8),
            Text(
              item.signalPair.name,
              style: GicTextStyle.body5.copyWith(
                color: GicColors.blue2,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            Text(
              item.createdAt.toJiffy().yMMMdjm,
              textAlign: TextAlign.end,
            ),
          ],
        ),
      ],
    ).padding(horizontal: Dimens.horizontalPadding, vertical: 4);
  }
}
