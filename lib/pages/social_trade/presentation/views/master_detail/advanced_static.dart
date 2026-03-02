import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/social_trade/domain/entity/master_detail_entity.dart';
import 'package:intro_slider/intro_slider.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:quiver/iterables.dart';

class AdvancedStatic extends StatelessWidget {
  final List<AdvancedStatisticsEntity> list;

  const AdvancedStatic({
    Key? key,
    required this.list,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return [
      [
        Text(
          'label.advancedStatistic'.tr,
          style: GicTextStyle.h5.copyWith(color: GicColors.orange1),
        ),
        const SizedBox(width: 10),
        Text('(${'label.general'.tr})', style: GicTextStyle.h6),
      ].toRow(),
      const SizedBox(height: 10),
      const SizedBox(height: 20),
      IntroSlider(
        key: UniqueKey(),
        isShowSkipBtn: false,
        isShowDoneBtn: false,
        isShowNextBtn: false,
        isShowPrevBtn: false,
        // Indicator
        indicatorConfig: const IndicatorConfig(
          colorIndicator: GicColors.orange1,
          sizeIndicator: 7,
          typeIndicatorAnimation: TypeIndicatorAnimation.sizeTransition,
        ),
        // Custom tabs
        listCustomTabs: indicatorList(),
      ).height(180),
    ].toColumn().padding(horizontal: 16);
  }

  List<Widget> indicatorList() {
    var partitionList = partition<AdvancedStatisticsEntity>(list, 4);
    return partitionList.map((e) => indicatorItem(list: e)).toList();
  }

  Widget indicatorItem({required List<AdvancedStatisticsEntity> list}) {
    return Column(
      children: List.generate(list.length, (index) {
        final isEven = index.isEven;
        final item = list[index];
        return cell(label: item.key, value: item.value)
            .backgroundColor(isEven ? Colors.transparent : GicColors.black5);
      }),
    ).border(top: 0.5);
  }

  Widget cell({required String label, required String value}) {
    return [
      Text(label, style: GicTextStyle.body5),
      Text(value, style: GicTextStyle.body5),
    ]
        .toRow(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
        )
        .padding(all: 8)
        .border(bottom: 0.5, left: 0.5, right: 0.5);
  }
}
