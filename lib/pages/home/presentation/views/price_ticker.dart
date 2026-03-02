import 'package:flutter/material.dart';

import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';

class PriceTickerItem extends StatelessWidget {
  final String pair;
  final String price;
  final bool isGain;

  const PriceTickerItem({
    Key? key,
    required this.pair,
    required this.price,
    required this.isGain,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final priceColor = isGain ? GicColors.green : GicColors.red;

    return Row(
      children: [
        Text(
          pair,
          style: GicTextStyle.label.copyWith(fontWeight: FontWeight.w500),
        ),
        const SizedBox(width: 8),
        Text(
          price,
          style: GicTextStyle.label.copyWith(color: priceColor),
        )
      ],
    );
  }
}
