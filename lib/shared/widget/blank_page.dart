import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:styled_widget/styled_widget.dart';

class PageBlankView extends StatelessWidget {
  final String title;
  final String subTitle;
  final String imageSvg;
  final double width;
  final double height;
  final MainAxisSize mainAxisSize;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;

  const PageBlankView({
    Key? key,
    required this.title,
    this.subTitle = '',
    required this.imageSvg,
    this.width = 244,
    this.height = 244,
    this.mainAxisSize = MainAxisSize.min,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: mainAxisSize,
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      children: [
        GetUtils.isImage(imageSvg)
            ? DefaultImageAsset(
                asset: imageSvg,
                width: width,
                height: height,
              )
            : SvgPicture.asset(
                imageSvg,
                width: width,
                height: height,
              ),
        Text(
          title,
          textAlign: TextAlign.center,
          style: GicTextStyle.h5.copyWith(color: GicColors.black),
        ).padding(top: 26, bottom: 12, horizontal: 32),
        Text(
          subTitle,
          textAlign: TextAlign.center,
          style: GicTextStyle.body3.copyWith(color: GicColors.black2),
        ).padding(horizontal: 36),
      ],
    );
  }
}
