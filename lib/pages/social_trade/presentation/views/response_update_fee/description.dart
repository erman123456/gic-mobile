import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:styled_widget/styled_widget.dart';

class Description extends StatelessWidget {
  final String follower;
  final String gain;
  final String drawdown;
  final VoidCallback? followerVoid;

  const Description({
    Key? key,
    required this.follower,
    required this.gain,
    required this.drawdown,
    this.followerVoid,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return [
      item(icon: Assets.profit, label: 'socialTrade.gain'.tr, value: gain),
      item(icon: Assets.lost, label: 'Drawdown', value: drawdown),
      item(
        icon: Assets.followers,
        label: 'Followers',
        value: follower,
        onTap: followerVoid,
      ),
    ].toRow(mainAxisAlignment: MainAxisAlignment.spaceAround);
  }

  Widget item(
      {required String icon,
      required String label,
      required String value,
      VoidCallback? onTap}) {
    return [
      [
        SvgPicture.asset(icon),
        const SizedBox(width: 10),
        Text(value),
      ].toRow(),
      const SizedBox(height: 6),
      [
        Text(label),
        Visibility(
          visible: onTap != null,
          child: SvgPicture.asset(
            Assets.lIconlyArrowRight2,
            width: 14,
            height: 14,
          ),
        ),
      ].toRow(),
    ].toColumn().ripple(enable: onTap != null).gestures(
          onTap: onTap,
        );
  }
}
