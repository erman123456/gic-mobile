import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

import 'default_shimmer.dart';

class DefaultImageNetwork extends StatelessWidget {
  /// if set to [true], can't use gesture on image
  final bool showImagePreviewOnTap;

  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;

  final Widget? errorWidget;
  final String? errorSvgPath;
  final double? errorWidth;
  final double? errorHeight;

  final Widget? placeholder;

  const DefaultImageNetwork({
    Key? key,
    required this.imageUrl,
    this.showImagePreviewOnTap = false,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.errorWidget,
    this.errorSvgPath,
    this.errorWidth,
    this.errorHeight,
    this.placeholder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (imageUrl == null) {
      return DefaultShimmer(
        width: width ?? 64,
        height: height ?? 64,
      );
    }

    final imageResult = CachedNetworkImage(
      imageUrl: imageUrl!,
      width: width,
      height: height,
      fit: fit,
      placeholder: (_, __) =>
          placeholder ??
          DefaultShimmer(
            width: width ?? 64,
            height: height ?? 64,
          ),
      errorWidget: (_, __, ___) =>
          errorWidget ??
          SvgPicture.asset(
            errorSvgPath ?? Assets.lIconlyImage,
            fit: BoxFit.contain,
            width: errorWidth ?? width ?? 64,
            height: errorHeight ?? height ?? 64,
          ),
    );

    // biar tetap bisa kasih custom gesture
    if (showImagePreviewOnTap) {
      return imageResult.gestures(onTap: () => showImagePreview(imageUrl!));
    }

    return imageResult;
  }
}
