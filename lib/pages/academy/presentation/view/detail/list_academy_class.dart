import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

class ListAcademyClass extends StatelessWidget {
  final String date;
  final String title;
  final VoidCallback? onTap;

  const ListAcademyClass({
    Key? key,
    required this.date,
    required this.title,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              date,
              style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
            ),
            const VerticalDivider(),
            Text(
              title,
              style: GicTextStyle.caption1.copyWith(color: GicColors.orange1),
            ).ripple().gestures(onTap: onTap)

          ],
        ).marginOnly(top: 9, bottom: 9),
        const Divider(),
      ],
    );
  }
}
