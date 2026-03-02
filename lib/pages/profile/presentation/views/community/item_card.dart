import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

class ItemCard extends StatelessWidget {
  final String iconSvgPath;
  final String titleText;
  final String subtitleText;
  final String? subtitleCaptionText;
  final VoidCallback? onTap;

  const ItemCard({
    Key? key,
    required this.iconSvgPath,
    required this.titleText,
    required this.subtitleText,
    this.subtitleCaptionText,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutGrid(
      columnSizes: [28.px, auto],
      rowSizes: [18.px, 12.px],
      children: [
        GridPlacement(
          rowSpan: 2,
          child: DefaultImageNetwork(
            imageUrl: iconSvgPath,
            width: 20,
            height: 20,
          ).padding().alignment(Alignment.centerLeft),
        ),
        Text(
          titleText,
          style: GicTextStyle.h6.copyWith(
            color: GicColors.black1,
          ),
        ),
        Row(
          children: [
            Text(
              subtitleText,
              style: GicTextStyle.caption2.copyWith(
                color: GicColors.black2,
              ),
            ),
            Visibility(
              visible: subtitleCaptionText != null,
              child: const VerticalDivider(),
            ),
            Visibility(
              visible: subtitleCaptionText != null,
              child: Text(
                subtitleCaptionText ?? '',
                style: GicTextStyle.caption2.copyWith(color: GicColors.black3),
              ),
            ),
          ],
        ).alignment(Alignment.centerLeft),
      ],
    )
        .padding(horizontal: 14, vertical: 6)
        .ripple(enable: onTap != null)
        .clipRRect(all: Dimens.borderRadius)
        .gestures(onTap: onTap)
        .decorated(
          color: GicColors.white,
          borderRadius: BorderRadius.circular(Dimens.borderRadius),
          border: Border.all(color: GicColors.black5),
        )
        .padding(vertical: 4);
  }
}
