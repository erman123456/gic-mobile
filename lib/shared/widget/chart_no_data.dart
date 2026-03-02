import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/theme/text_theme.dart';
import 'package:graphic/graphic.dart';
import 'package:styled_widget/styled_widget.dart';

class ChartNoData extends StatelessWidget {
  const ChartNoData({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dailyChart = [
      {'label': 'dummy1', 'gain': 10},
      {'label': 'dummy2', 'gain': 11},
      {'label': 'dummy3', 'gain': 12},
      {'label': 'dummy4', 'gain': 11},
      {'label': 'dummy5', 'gain': 12},
      {'label': 'dummy6', 'gain': 11},
      {'label': 'dummy7', 'gain': 12},
    ];
    return [
      Text('message.noGraphData'.tr,
              style: GicTextStyle.body4.copyWith(color: GicColors.black3))
          .center()
          .padding(top: 10),
      Chart(
        data: dailyChart,
        variables: {
          'label': Variable(
            accessor: (Map map) => map['label'] as String,
          ),
          'gain': Variable(
            accessor: (Map map) => map['gain'] as num,
            scale: LinearScale(min: 9, max: 15),
          ),
        },
        elements: [
          AreaElement(
            gradient: GradientAttr(
              value: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  GicColors.black4,
                  Colors.white.withOpacity(.4),
                ],
              ),
            ),
          ),
          LineElement(
            color: ColorAttr(value: GicColors.black3),
          ),
        ],
      ).height(100),
      Container(
        color: Colors.transparent,
        width: double.infinity,
        height: 100,
      ),
    ].toStack();
  }
}
