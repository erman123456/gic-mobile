import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';

class DefaultImageAsset extends StatelessWidget {
  final String asset;
  final double? width;
  final double? height;
  final BoxFit boxFit;
  final AlignmentGeometry alignment;
  final Color? color;

  final Widget? errorWidget;
  final String errorSvgPath;
  final double errorWidth;
  final double errorHeight;

  const DefaultImageAsset({
    Key? key,
    required this.asset,
    this.width,
    this.height,
    this.boxFit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.color,
    this.errorWidget,
    this.errorSvgPath = Assets.lIconlyImage,
    this.errorWidth = 64,
    this.errorHeight = 64,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      width: width,
      height: height,
      fit: boxFit,
      color: color,
      errorBuilder: (_, __, ___) =>
          errorWidget ??
          SvgPicture.asset(
            errorSvgPath,
            width: errorWidth,
            height: errorHeight,
          ),
    );
  }
}
