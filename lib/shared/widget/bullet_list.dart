import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

class BulletList extends StatelessWidget {
  final String content;

  const BulletList({
    Key? key,
    required this.content,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 4, height: 4)
            .decorated(
              shape: BoxShape.circle,
              color: GicColors.black2,
            )
            .padding(top: 5, horizontal: 8),
        Expanded(
          child: Text(
            content,
            textAlign: TextAlign.start,
            style: GicTextStyle.body5,
          ),
        ),
      ],
    ).padding(vertical: 2);
  }
}
