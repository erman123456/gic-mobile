import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:styled_widget/styled_widget.dart';

class AssetEstimateCard extends StatelessWidget {
  final String? currentBalance;

  const AssetEstimateCard({
    Key? key,
    required this.currentBalance,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            currentBalance == null
                ? DefaultShimmer(width: .4.sw, height: 24)
                : Text(
                    '$currentBalance IDR',
                    style: GicTextStyle.label2.copyWith(color: GicColors.blue2),
                  ),
            Text(
              'label.estimated'.tr,
              style: GicTextStyle.medium10.copyWith(color: GicColors.blue2),
            ),
          ],
        ).expanded(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Powered by :'.tr,
              style: GicTextStyle.caption2.copyWith(color: GicColors.blue2),
            ).marginOnly(bottom: 4),
            SvgPicture.asset(
              Assets.primadax,
              height: 21.r,
              colorFilter:
                  const ColorFilter.mode(GicColors.blue2, BlendMode.srcIn),
            ),
          ],
        ),
      ],
    ).padding(all: 12).card(
          color: Colors.white.withOpacity(.8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Dimens.borderRadius),
          ),
        );
  }
}
