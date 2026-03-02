import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

class DefaultSelectCheck<T> extends StatelessWidget {
  final String titleText;
  final List<Tuple2<T, String>> items;
  final Tuple2<T, String>? currentItem;
  final Function(Tuple2<T, String>) onChanged;
  final bool isEnabled;

  const DefaultSelectCheck({
    Key? key,
    required this.titleText,
    required this.items,
    this.currentItem,
    required this.onChanged,
    this.isEnabled = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(titleText, style: GicTextStyle.caption1),
        const SizedBox(height: 8),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: items.map<Widget>(
            (element) {
              final isSelected = currentItem?.value1 == element.value1;
              final color = isSelected
                  ? GicColors.orange1
                  : isEnabled
                      ? GicColors.black2
                      : GicColors.black4;
              return [
                Text(
                  element.value2,
                  style: GicTextStyle.caption1.copyWith(
                    color: color,
                    fontWeight: isSelected ? FontWeight.bold : null,
                  ),
                ).padding(vertical: 8),
                const Spacer(),
                Visibility(
                  visible: isSelected,
                  child: SvgPicture.asset(Assets.check, height: 24),
                )
              ]
                  .toRow()
                  .padding(horizontal: 16, vertical: 4)
                  .ripple(enable: isEnabled)
                  .gestures(onTap: isEnabled ? () => onChanged(element) : null)
                  .decorated(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: color),
                  )
                  .padding(vertical: 4);
            },
          ).toList(),
        ),
      ],
    );
  }
}
