import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

class StyledUtils {
  StyledUtils._();

  static Widget rippleEffect(Widget child) {
    return child.ripple(
      splashColor: GicColors.orange1.withOpacity(.6),
      highlightColor: GicColors.orange1.withOpacity(.1),
      customBorder: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Dimens.borderRadius),
      ),
    );
  }
}
