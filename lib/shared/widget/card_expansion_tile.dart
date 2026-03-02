import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:styled_widget/styled_widget.dart';

class CardExpansionTile extends StatefulWidget {
  final bool isDefaultExpanded;
  final String title;
  final List<Widget> children;
  final bool isRounded;
  final bool noBorder;
  final TextAlign? titleTextAlign;
  final Color? titleColor;
  final Color? arrowColor;
  final Color? backgroundColor;

  const CardExpansionTile({
    Key? key,
    required this.title,
    this.children = const <Widget>[],
    this.isDefaultExpanded = false,
    this.isRounded = true,
    this.noBorder = false,
    this.titleTextAlign = TextAlign.start,
    this.titleColor = GicColors.black,
    this.arrowColor = GicColors.black,
    this.backgroundColor = GicColors.white,
  }) : super(key: key);

  @override
  CardExpansionTileState createState() => CardExpansionTileState();
}

class CardExpansionTileState extends State<CardExpansionTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animCtrl;
  late final Tween<double> _tween;

  late bool isOpen = false;

  @override
  void initState() {
    _animCtrl = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );
    _tween = Tween(begin: .0, end: .5);

    if (widget.isDefaultExpanded) {
      _animCtrl.forward();
    }

    super.initState();
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      initiallyExpanded: widget.isDefaultExpanded,
      title: Text(
        widget.title,
        style: GicTextStyle.caption1.copyWith(color: widget.titleColor),
        textAlign: widget.titleTextAlign,
      ),
      trailing: RotationTransition(
        turns: _tween.animate(_animCtrl),
        child: SvgPicture.asset(
          Assets.lIconlyArrowDown2,
          width: 24,
          height: 24,
          colorFilter: ColorFilter.mode(widget.arrowColor ?? Colors.black, BlendMode.srcIn),
        ),
      ),
      onExpansionChanged: (isOpen) {
        if (isOpen) {
          _animCtrl.forward();
        } else {
          _animCtrl.animateBack(0);
        }
      },
      children: widget.children,
    ).decorated(
      color: widget.backgroundColor,
      borderRadius: BorderRadius.circular(
        widget.isRounded ? Dimens.borderRadius : 0,
      ),
      border: widget.noBorder ? null : Border.all(color: GicColors.black5),
    );
  }
}
