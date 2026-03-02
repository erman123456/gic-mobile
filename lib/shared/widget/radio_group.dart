import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

class RadioGroup extends StatelessWidget {
  final String label;
  final bool isRequired;
  final List<Widget> children;
  final bool isOneLine;

  const RadioGroup({
    Key? key,
    required this.label,
    required this.children,
    this.isRequired = true,
    this.isOneLine = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Widget checkboxListType =
        isOneLine ? _oneLineType() : _layoutGridType();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
            children: [
              TextSpan(text: label),
              TextSpan(
                text: isRequired ? ' *' : '',
                style: const TextStyle(color: GicColors.red),
              )
            ],
          ),
        ),
        const SizedBox(height: 4),
        checkboxListType,
      ],
    ).padding(top: 14);
  }

  Widget _layoutGridType() {
    return LayoutGrid(
      columnSizes: const [auto, auto],
      rowSizes: List.generate((children.length / 2).ceil(), (_) => auto),
      children: children,
    );
  }

  Widget _oneLineType() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }
}
