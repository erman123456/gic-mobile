import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:styled_widget/styled_widget.dart';

class SlideItem extends StatelessWidget {
  final String svgPath;
  final String title;
  final String content;

  const SlideItem({
    Key? key,
    required this.svgPath,
    required this.title,
    required this.content,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.network(
          svgPath,
          width: 200.r,
          placeholderBuilder: (_) => DefaultShimmer(
            width: 200.r,
            height: 200.r,
          ),
        ),
        Text(
          title,
          textAlign: TextAlign.center,
          style: GicTextStyle.h4,
        ).padding(top: 26.h, bottom: 12.h, horizontal: 32.w),
        Text(
          content,
          textAlign: TextAlign.center,
          style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
        ).padding(horizontal: 36.w),
      ],
    );
  }
}
