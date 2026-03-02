import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

class DefaultButtonWithIcon extends StatelessWidget {
  final String svgAssets;
  final String label;
  final bool isLoading;
  final VoidCallback onTap;

  const DefaultButtonWithIcon({
    required this.svgAssets,
    required this.label,
    required this.onTap,
    this.isLoading = false,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator().constrained(width: 18, height: 18)
        ],
      )
          .padding(vertical: 10)
          .card(color: GicColors.black4, elevation: 0)
          .padding(horizontal: 16)
          .safeArea();
    }

    return [
      SvgPicture.asset(
        svgAssets,
        width: 18,
        height: 18,
        colorFilter: const ColorFilter.mode(GicColors.white, BlendMode.srcIn),
      ),
      Text(
        label,
        style: GicTextStyle.body1.copyWith(color: GicColors.white),
      ).padding(horizontal: 15),
    ]
        .toRow(mainAxisAlignment: MainAxisAlignment.center)
        .padding(vertical: 10)
        .card(color: GicColors.orange1, elevation: 0)
        .padding(horizontal: 16)
        .gestures(onTap: onTap)
        .safeArea();
  }
}
