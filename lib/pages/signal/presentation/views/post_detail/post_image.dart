import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

class PostImage extends StatelessWidget {
  final String imageUrl;
  final String openPrice;
  final String takeProfit;
  final String stopLoss;

  final VoidCallback? onImageTap;

  const PostImage({
    Key? key,
    required this.imageUrl,
    required this.openPrice,
    required this.takeProfit,
    required this.stopLoss,
    this.onImageTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        DefaultImageNetwork(
          imageUrl: imageUrl,
          fit: BoxFit.cover,
          width: double.infinity,
        ).ripple(enable: onImageTap != null).gestures(onTap: onImageTap),
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            height: 54,
            decoration: BoxDecoration(color: Colors.black.withOpacity(.4)),
            child: _signalTriggerValue().center(),
          ),
        ).clipRect().alignment(Alignment.bottomCenter),
      ],
    ).aspectRatio(aspectRatio: 3 / 2).clipRRect(all: 8);
  }

  Widget _signalTriggerValue() {
    final labelTextStyle =
        GicTextStyle.caption2.copyWith(color: GicColors.white);
    final valueTextStyle = GicTextStyle.body2.copyWith(color: Colors.white);

    return LayoutGrid(
      columnSizes: [1.fr, 1.fr, 1.fr],
      rowSizes: [12.px, 24.px],
      children: [
        Text('form.createSignal.openPrice'.tr, style: labelTextStyle).center(),
        Text(
          'form.createSignal.takeProfit'.tr,
          style: labelTextStyle,
        ).center(),
        Text('form.createSignal.stopLoss'.tr, style: labelTextStyle).center(),
        Text(openPrice, style: valueTextStyle).center(),
        Text(takeProfit, style: valueTextStyle).center(),
        Text(stopLoss, style: valueTextStyle).center(),
      ],
    );
  }
}
