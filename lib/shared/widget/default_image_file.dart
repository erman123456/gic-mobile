import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';

class DefaultImageFile extends StatelessWidget {
  final File file;
  final double? width;
  final double? height;
  final BoxFit boxFit;

  final Widget? errorWidget;
  final String errorSvgPath;
  final double errorWidth;
  final double errorHeight;

  const DefaultImageFile({
    Key? key,
    required this.file,
    this.width,
    this.height,
    this.boxFit = BoxFit.cover,
    this.errorWidget,
    this.errorSvgPath = Assets.lIconlyImage,
    this.errorWidth = 64,
    this.errorHeight = 64,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Image.file(
      file,
      width: width,
      height: height,
      fit: boxFit,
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
