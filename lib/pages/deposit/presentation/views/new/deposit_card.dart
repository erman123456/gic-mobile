import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:styled_widget/styled_widget.dart';

class DepositCard extends StatelessWidget {
  final String estimation;

  const DepositCard({required this.estimation, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return [
      Styled.widget(
        child: const DefaultImageAsset(
          asset: Assets.bgOrangeAbstract,
          boxFit: BoxFit.fitWidth,
        ),
      ).width(double.infinity).height(120).clipRRect(all: 8),
      __descriptionCard().padding(vertical: 20),
      __photo().alignment(Alignment.bottomRight),
    ].toStack().padding(horizontal: 16, top: 16);
  }

  Widget __descriptionCard() {
    return [
      estimation.isEmpty
          ? const DefaultShimmer(
              width: 150,
              height: 20,
            )
          : Text('$estimation IDR',
                  style: GicTextStyle.h4.copyWith(color: GicColors.white))
              .padding(bottom: 5),
      Text('withdraw.label.balance'.tr,
          style: GicTextStyle.label.copyWith(color: GicColors.white)),
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.start).padding(left: 16);
  }

  Widget __photo() {
    return SizedBox(
      child: SvgPicture.asset(Assets.walletIcon),
    );
  }
}
