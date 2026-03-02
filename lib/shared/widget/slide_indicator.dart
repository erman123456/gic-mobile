import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/colors.dart';

class SlideIndicator extends StatelessWidget {
  final int active;
  final int itemCount;
  final double indicatorSize;
  final EdgeInsets indicatorPadding;
  final Color activeColor;
  final Color idleColor;
  final MainAxisSize mainAxisSize;

  const SlideIndicator({
    Key? key,
    this.itemCount = 0,
    this.active = 0,
    this.activeColor = GicColors.orange1,
    this.idleColor = GicColors.black3,
    this.indicatorSize = 8,
    this.indicatorPadding = const EdgeInsets.all(3.0),
    this.mainAxisSize = MainAxisSize.max,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: mainAxisSize,
      children: List.generate(
        itemCount,
        (index) => Padding(
          padding: indicatorPadding,
          child: Container(
            width: indicatorSize,
            height: indicatorSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: index == active ? activeColor : idleColor,
            ),
          ),
        ),
      ),
    );
  }
}
