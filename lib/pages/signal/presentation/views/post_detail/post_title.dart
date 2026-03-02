import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/sell_buy_widget.dart';

class PostTitle extends StatelessWidget {
  final String title;
  final int idStatus;
  final String nameStatus;
  final String pair;
  final String executionCount;

  final bool showExecutedCount;

  const PostTitle({
    Key? key,
    required this.title,
    required this.idStatus,
    required this.nameStatus,
    required this.pair,
    required this.executionCount,
    this.showExecutedCount = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GicTextStyle.h6,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            SellBuyWidget(id: idStatus, name: nameStatus),
            const SizedBox(width: 8),
            Text(
              pair,
              style: GicTextStyle.body5.copyWith(
                color: GicColors.blue2,
                fontWeight: FontWeight.bold,
              ),
            ),
            const VerticalDivider(width: 8, thickness: .5),
            Visibility(
              visible: showExecutedCount,
              child: Text(
                executionCount,
                style: GicTextStyle.body5.copyWith(color: GicColors.blue2),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
