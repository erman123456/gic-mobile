import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

class TabButton extends StatelessWidget {
  final bool isActive;
  final VoidCallback? onTap;

  final String label;

  const TabButton({
    Key? key,
    this.isActive = false,
    this.label = '',
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isActive ? GicColors.orange1 : GicColors.black5,
        textStyle: GicTextStyle.label,
      ),
      onPressed: onTap,
      child: Text(
        label,
        style: TextStyle(
          color: isActive ? GicColors.white : GicColors.black1,
        ),
      ),
    ).width(double.infinity);
  }
}
