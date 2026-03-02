import 'package:flutter/material.dart';
import 'package:get/get_utils/src/get_utils/get_utils.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/status_utils.dart';
import 'package:styled_widget/styled_widget.dart';

class SellBuyWidget extends StatelessWidget {
  final int id;
  final String name;

  const SellBuyWidget({
    Key? key,
    required this.id,
    required this.name,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bgColor =
        StatusUtil.statusIsSell(id) ? GicColors.red : GicColors.green;
    return Text(
      GetUtils.capitalizeFirst(name) ?? '',
      style: GicTextStyle.label.copyWith(color: Colors.white),
    )
        .padding(horizontal: 18, vertical: 2)
        .decorated(color: bgColor, borderRadius: BorderRadius.circular(24));
  }
}
