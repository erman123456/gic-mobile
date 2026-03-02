import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

class DefaultTooltip extends StatelessWidget {
  final Widget? child;
  final String message;
  final bool isMessage;

  static final defaultChildIcon = SvgPicture.asset(
    Assets.lIconlyDangerCircle,
    width: 12,
    height: 12,
    colorFilter: const ColorFilter.mode(GicColors.black2, BlendMode.srcIn),
  ).padding(all: 4).ripple();

  const DefaultTooltip({
    Key? key,
    this.child,
    required this.message,
    this.isMessage = true,
  }) : super(key: key);

  static const textStyle = TextStyle(
    fontFamily: GicTextStyle.robotoFont,
    color: GicColors.black3,
    fontSize: 10,
    fontWeight: FontWeight.w400,
  );

  @override
  Widget build(BuildContext context) {
    final key = GlobalKey<State<Tooltip>>();

    return Tooltip(
      key: isMessage ? key : null,
      message: message,
      textStyle: textStyle,
      decoration: BoxDecoration(color: GicColors.white, boxShadow: [
        BoxShadow(
          blurRadius: 3,
          spreadRadius: 1,
          color: Colors.black.withOpacity(.1),
        ),
      ]),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      height: 23,
      verticalOffset: 10,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _onTap(key),
        child: child ?? defaultChildIcon,
      ),
    );
  }

  void _onTap(GlobalKey key) {
    final dynamic tooltip = key.currentState;
    tooltip?.ensureTooltipVisible();
  }
}
