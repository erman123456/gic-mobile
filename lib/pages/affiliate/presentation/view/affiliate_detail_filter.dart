import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/affiliate/presentation/controllers/affiliate_detail_controller.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:styled_widget/styled_widget.dart';

class AffiliateDetailFilter extends GetView<AffiliateDetailController> {
  const AffiliateDetailFilter({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildContent().parent(_buildCard);
  }

  Widget _buildCard({required Widget child}) {
    const radius = Radius.circular(10);
    const cardBorder = BorderRadius.only(topLeft: radius, topRight: radius);

    return Styled.widget(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 4, width: 30)
              .decorated(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(4),
              )
              .alignment(Alignment.topCenter)
              .padding(top: 8),
          child.padding(
            horizontal: Dimens.horizontalPadding,
            vertical: 12,
          ),
        ],
      ),
    ).decorated(
      color: Colors.white,
      borderRadius: cardBorder,
    );
  }

  Widget _buildContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Filter'.tr,
          style: GicTextStyle.h5.copyWith(color: GicColors.black1),
        ),
        Text(
          'label.bonusPeriod'.tr,
          style: GicTextStyle.label.copyWith(color: GicColors.black2),
        ).padding(top: 8, bottom: 8),
        _periodFilter(),
        const SizedBox(height: 24),
        _button(
          'wallet.filterApply'.tr,
          () => controller.filterApply(),
          true,
        ).width(120).height(28.sp).alignment(Alignment.centerRight),
      ],
    ).padding(top: 12).safeArea();
  }

  Widget _periodFilter() {
    return Obx(
      () {
        final periodList = controller.filterPeriodList;

        if (periodList.isEmpty) {
          return const DefaultShimmer(width: 120, height: 21);
        }

        return Wrap(
          direction: Axis.horizontal,
          alignment: WrapAlignment.start,
          spacing: 18,
          children: List.generate(periodList.length, (index) {
            final currItem = periodList[index];
            return _button(
              currItem.name,
              () => controller.currFilterPeriod.value = currItem.id,
              currItem.id == controller.currFilterPeriod.value,
            );
          }),
        );
      },
    );
  }

  Widget _button(String text, VoidCallback onTap, bool isActive) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isActive ? GicColors.orange1 : GicColors.white,
        side: const BorderSide(color: GicColors.orange1),
        visualDensity: VisualDensity.compact,
        padding: const EdgeInsets.symmetric(horizontal: 21),
      ),
      onPressed: onTap,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: GicTextStyle.medium10.copyWith(
          color: isActive ? GicColors.white : GicColors.orange1,
        ),
      ),
    );
  }
}
