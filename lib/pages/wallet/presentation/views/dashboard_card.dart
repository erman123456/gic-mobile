import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DashboardCard extends StatelessWidget {
  final String title;
  final String balance;
  final String converted;

  const DashboardCard({
    Key? key,
    required this.title,
    required this.balance,
    required this.converted,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.loose,
      children: [
        const DefaultImageAsset(
          asset: Assets.bgOrangeAbstract,
          boxFit: BoxFit.cover,
        ),
        const SizedBox.expand().backgroundLinearGradient(
          colors: [Colors.white, Colors.white.withOpacity(0)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0, 1],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(title, style: GicTextStyle.label),
            Text(
              balance,
              style: GicTextStyle.h4.copyWith(fontSize: 36.sp),
              overflow: TextOverflow.fade,
              maxLines: 1,
              softWrap: false,
            ),
            Text(converted, style: GicTextStyle.label)
          ],
        ).padding(vertical: 8.h, horizontal: 12.w),
      ],
    )
        .clipRRect(all: Dimens.borderRadius)
        .padding(horizontal: 4.w, vertical: 8.h);
  }
}
