import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

class VerticalDivider extends StatelessWidget {
  final double height;
  final double width;

  const VerticalDivider({
    Key? key,
    this.height = 20,
    this.width = 2,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height, width: width)
        .backgroundColor(GicColors.black5);
  }
}
