import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:styled_widget/styled_widget.dart';

class DefaultButton extends StatelessWidget {
  final bool isActive;
  final bool isDisabled;
  final String label;
  final TextStyle? sizeText;
  final VoidCallback? onPressed;
  final String? icon;

  const DefaultButton({
    required this.label,
    this.isDisabled = false,
    this.isActive = true,
    this.sizeText,
    required this.onPressed,
    this.icon,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textColor = isDisabled
        ? GicColors.black2
        : isActive
            ? GicColors.white
            : GicColors.orange1;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isDisabled
            ? GicColors.black4
            : isActive
                ? GicColors.orange1
                : GicColors.white,
        side: BorderSide(
          color: isDisabled ? GicColors.black4 : GicColors.orange1,
        ),
      ),
      onPressed: onPressed,
      child: [
        Visibility(
          visible: icon != null,
          child: SvgPicture.asset(
            icon ?? Assets.lIconlyChat,
            colorFilter: ColorFilter.mode(textColor, BlendMode.srcIn),
            width: 24,
            height: 24,
          ),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: (sizeText ?? GicTextStyle.label).copyWith(color: textColor),
        ),
      ].toRow(mainAxisAlignment: MainAxisAlignment.center),
    );
  }
}
