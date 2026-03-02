import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/assets.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

class ImagePosition extends StatelessWidget {
  final String imagePath;
  final int position;
  final Color borderColor;
  final String nickname;
  final String categoryName;
  final String roi;

  const ImagePosition({
    required this.imagePath,
    required this.position,
    required this.borderColor,
    required this.nickname,
    required this.categoryName,
    required this.roi,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double imageSize = position == 1 ? 100 : 60;
    double borderSize = position == 1 ? 110 : 80;
    double paddingPosition = position == 1 ? 170 : 65;
    double paddingTop = position == 1 ? 75 : 0;
    return [
      [
        DefaultImageNetwork(
          imageUrl: imagePath,
          width: imageSize,
          height: imageSize,
        )
            .padding(all: 5)
            .backgroundColor(borderColor)
            .constrained(width: borderSize, height: borderSize)
            .clipOval()
            .center()
            .padding(top: paddingTop),
        Visibility(
          visible: position == 1,
          child: const DefaultImageAsset(asset: Assets.crown).center(),
        ),
        Text(
          '$position',
        )
            .center()
            .backgroundColor(borderColor)
            .clipOval()
            .padding(all: 5)
            .backgroundColor(GicColors.black)
            .constrained(width: 35, height: 35)
            .clipOval()
            .center()
            .padding(top: paddingPosition),
      ].toStack(),
      AutoSizeText(
        nickname,
        textAlign: TextAlign.center,
        style: GicTextStyle.h5.copyWith(color: GicColors.black2),
      ).center().padding(top: 10),
      AutoSizeText(
        categoryName,
        textAlign: TextAlign.center,
        style: GicTextStyle.h6.copyWith(color: GicColors.black2),
      ).center().padding(vertical: 5),
      AutoSizeText(
        roi,
        textAlign: TextAlign.center,
        style: GicTextStyle.h5.copyWith(color: GicColors.green),
      ).center(),
    ].toColumn();
  }
}
