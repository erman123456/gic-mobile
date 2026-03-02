import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';

class TermsAndConditionText extends StatelessWidget {
  final String section1;
  final String section2;
  final String section3;

  final VoidCallback? onTapSection2;

  const TermsAndConditionText({
    Key? key,
    required this.section1,
    required this.section2,
    required this.section3,
    this.onTapSection2,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        text: section1,
        style: GicTextStyle.label.copyWith(color: GicColors.black1),
        children: [
          TextSpan(
            text: ' $section2 ',
            style: GicTextStyle.label.copyWith(color: GicColors.orange1),
            recognizer: TapGestureRecognizer()..onTap = onTapSection2,
          ),
          TextSpan(
            text: section3,
            style: GicTextStyle.label.copyWith(color: GicColors.black1),
          ),
        ],
      ),
    );
  }
}
