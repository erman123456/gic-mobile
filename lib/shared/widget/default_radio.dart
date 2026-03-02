import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

class DefaultRadio<T> extends StatelessWidget {
  final String label;
  final T value;
  final T? groupValue;
  final bool isDisable;
  final Function(T?) onChanged;

  const DefaultRadio({
    Key? key,
    required this.label,
    required this.value,
    required this.groupValue,
    this.isDisable = false,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Styled.widget(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Radio<T>(
            value: value,
            groupValue: groupValue,
            onChanged: onChanged,
            activeColor: GicColors.orange1,
            visualDensity: VisualDensity.compact,
          ),
          Text(
            label,
            style: GicTextStyle.label.copyWith(
              color: isDisable ? GicColors.black4 : GicColors.black2,
            ),
          ).gestures(onTap: () {
            if (value != groupValue) {
              onChanged(value);
            }
          }).expanded(),
        ],
      ),
    ).padding(right: 24);
  }
}
