import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

class DepositStep extends StatelessWidget {
  final int number;
  final String instruction;

  const DepositStep({
    Key? key,
    required this.number,
    required this.instruction,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          number.toString(),
          style: GicTextStyle.caption2.copyWith(color: GicColors.white),
        )
            .padding(all: 4)
            .decorated(shape: BoxShape.circle, color: GicColors.blue1)
            .alignment(Alignment.topCenter),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            instruction,
            style: GicTextStyle.body3,
          ),
        ),
      ],
    );
  }
}
