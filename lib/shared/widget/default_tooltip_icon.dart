import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

class DefaultTooltipIcon extends StatelessWidget {
  final double size;
  final double padding;
  final bool withRipple;
  final Color color;

  const DefaultTooltipIcon({
    Key? key,
    this.size = 12,
    this.padding = 4,
    this.withRipple = true,
    this.color = GicColors.black,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      Assets.lIconlyDangerCircle,
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    ).padding(all: padding).ripple(enable: withRipple);
  }
}
