import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

class ButtonWithIconSmall extends StatelessWidget {
  final String label;
  final String svgAsset;
  final double iconSize;
  final VoidCallback? onTap;

  const ButtonWithIconSmall({
    Key? key,
    required this.label,
    required this.svgAsset,
    this.iconSize = 16,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          svgAsset,
          width: iconSize,
          height: iconSize,
          colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: GicTextStyle.body5.copyWith(color: Colors.white),
        ),
      ],
    )
        .padding(horizontal: 12, vertical: 4)
        .ripple(enable: onTap != null)
        .decorated(
          color: onTap != null ? GicColors.orange1 : GicColors.black4,
          borderRadius: BorderRadius.circular(4),
        )
        .gestures(onTap: onTap);
  }
}
