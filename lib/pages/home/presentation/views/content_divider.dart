import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/colors.dart';

class ContentDivider extends StatelessWidget {
  const ContentDivider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Divider(
      thickness: 2,
      color: GicColors.black5,
    );
  }
}
