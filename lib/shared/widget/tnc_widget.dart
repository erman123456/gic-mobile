import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:gic_mobile/constants/constants.dart';

class TncWidget extends StatelessWidget {
  final List<String> labels;
  final List<VoidCallback?> onTaps;
  final RxBool? isChecked;

  const TncWidget({
    Key? key,
    required this.labels,
    required this.onTaps,
    this.isChecked,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (isChecked?.value != null) {
      return Row(
        children: [
          Obx(
            () => Checkbox(
              activeColor: GicColors.orange1,
              value: isChecked?.value,
              tristate: true,
              onChanged: (val) => isChecked?.toggle(),
            ),
          ),
          RichText(
            textAlign: TextAlign.left,
            text: TextSpan(
              children: [
                for (int i = 0; i < labels.length; i++)
                  TextSpan(
                    text: labels[i],
                    style: onTaps[i] == null
                        ? GicTextStyle.body4.copyWith(color: GicColors.black2)
                        : GicTextStyle.labelButton,
                    recognizer: TapGestureRecognizer()..onTap = onTaps[i],
                  ),
              ],
            ),
          ).expanded()
        ],
      ).ripple().gestures(onTap: () => isChecked?.toggle());
    }

    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          for (int i = 0; i < labels.length; i++)
            TextSpan(
              text: labels[i],
              style: onTaps[i] == null
                  ? GicTextStyle.body4.copyWith(color: GicColors.black2)
                  : GicTextStyle.labelButton,
              recognizer: TapGestureRecognizer()..onTap = onTaps[i],
            ),
        ],
      ),
    );
  }
}
