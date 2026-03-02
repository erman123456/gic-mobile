import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

class PrizesItem extends StatelessWidget {
  final String image;
  final String body;
  final String amount;
  final String description;
  final bool isOpen;

  const PrizesItem({
    Key? key,
    required this.image,
    required this.body,
    required this.amount,
    required this.description,
    required this.isOpen,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return [
      DefaultImageNetwork(imageUrl: image, width: 40, height: 40),
      AutoSizeText(
        body,
        style: GicTextStyle.body1,
      ).padding(left: 10, right: 60).expanded(),
      <Widget>[
        AutoSizeText(
          "$amount GICT",
          style: GicTextStyle.h5.copyWith(color: GicColors.green),
        ),
        AutoSizeText(
          description,
          style: GicTextStyle.body4.copyWith(color: GicColors.black3),
        ),
      ].toColumn().alignment(Alignment.bottomRight),
    ].toRow();
  }
}
