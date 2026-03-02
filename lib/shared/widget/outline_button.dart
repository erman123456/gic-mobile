import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/dimens.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:styled_widget/styled_widget.dart';

class GicOutlineButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final Color primaryColor;
  final Color? backgroundColor;
  final FontWeight? fontWeight;
  final double? paddingVertical;
  final double? paddingHorizontal;
  final double? fontSize;
  final bool? isActive;

  const GicOutlineButton({
    Key? key,
    required this.label,
    required this.onTap,
    this.primaryColor = GicColors.orange1,
    this.backgroundColor,
    this.fontWeight,
    this.paddingVertical = 12,
    this.paddingHorizontal = 16,
    this.fontSize = 14,
    this.isActive,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isActiveValue = isActive ?? onTap != null;
    final color = isActiveValue ? primaryColor : GicColors.black3;

    return Styled.text(label, textAlign: TextAlign.center)
        .textStyle(GicTextStyle.h6.copyWith(
          color: color,
          fontSize: fontSize,
          fontWeight: fontWeight,
        ))
        .textColor(color)
        .padding(vertical: paddingVertical, horizontal: paddingHorizontal)
        .ripple(
            splashColor: GicColors.orange1.withOpacity(isActiveValue ? .7 : 0))
        .gestures(onTap: onTap)
        .clipRRect(all: Dimens.borderRadius)
        .decorated(
          border: Border.all(color: color),
          borderRadius: BorderRadius.circular(Dimens.borderRadius),
          color: backgroundColor,
        )
        .constrained(maxWidth: 300.w, minWidth: 64.w);
  }
}
