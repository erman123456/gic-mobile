import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/presentation/controllers/social_trade_controller.dart';
import 'package:gic_mobile/shared/widget/outline_button.dart';
import 'package:styled_widget/styled_widget.dart';

class FilterSheet extends GetView<SocialTradeController> {
  const FilterSheet({Key? key}) : super(key: key);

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
          'Filter',
          style: GicTextStyle.h5,
          textAlign: TextAlign.start,
        ),
        const SizedBox(height: 8),
        ..._buildGain(),
        const SizedBox(height: 18),
        ..._buildFollower(),
        const SizedBox(height: 18),
        _buildAction(),
      ],
    ).padding(top: 12).safeArea();
  }

  Widget _filterButton<T>({
    required T value,
    required Rx<T> selectedValue,
    required String label,
  }) {
    return Obx(
      () => GicOutlineButton(
        label: label,
        primaryColor:
            selectedValue.value == value ? GicColors.orange1 : GicColors.black3,
        paddingVertical: 8.h,
        onTap: () => selectedValue.value = value,
      ),
    );
  }

  Widget _buildAction() {
    return Row(
      children: [
        Expanded(
          child: TextButton(
            onPressed: () => controller.clearFilter(),
            child: Text('wallet.filterReset'.tr),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              textStyle: GicTextStyle.h5
                  .copyWith(fontWeight: FontWeight.w400, fontSize: 14),
            ),
            onPressed: () => controller.applyFilter(),
            child: Text('wallet.filterApply'.tr),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildGain() {
    return [
      Text(
        'socialTrade.gain'.tr,
        style: GicTextStyle.label.copyWith(color: GicColors.black2),
      ),
      const SizedBox(height: 4),
      Obx(
        () => Wrap(
          runSpacing: 8.w,
          spacing: 8.w,
          children: controller.filterGainList
              .map(
                (item) => _filterButton<int>(
                  label: item.name,
                  value: item.id,
                  selectedValue: controller.filteredGain,
                ),
              )
              .toList(),
        ),
      ).padding(vertical: 8),
    ];
  }

  List<Widget> _buildFollower() {
    return [
      Text(
        'socialTrade.followerCount'.tr,
        style: GicTextStyle.label.copyWith(color: GicColors.black2),
      ),
      const SizedBox(height: 4),
      Obx(
        () => Wrap(
          runSpacing: 8.w,
          spacing: 8.w,
          children: controller.filterFollowerList
              .map(
                (item) => _filterButton<int>(
                  label: item.name,
                  value: item.id,
                  selectedValue: controller.filteredFollower,
                ),
              )
              .toList(),
        ),
      ).padding(vertical: 8),
    ];
  }
}
