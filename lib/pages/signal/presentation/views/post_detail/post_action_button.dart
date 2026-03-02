import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

class PostActionButtonIcon extends StatelessWidget {
  final String iconAsset;
  final String label;

  final VoidCallback? onTap;

  const PostActionButtonIcon({
    Key? key,
    required this.iconAsset,
    required this.label,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(iconAsset),
        const SizedBox(width: 12),
        Text(
          label,
          style: GicTextStyle.body2.copyWith(color: GicColors.black2),
        ),
      ],
    )
        .padding(horizontal: 16, vertical: 8)
        .ripple(enable: onTap != null)
        .gestures(onTap: onTap);
  }
}
