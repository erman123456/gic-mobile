import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:styled_widget/styled_widget.dart';

class Graph extends StatelessWidget {
  static List<Color> gradientColors = [
    const Color(0x00FF6600),
    GicColors.orange1,
  ];

  static const lineColor = Color(0xffcdcdcd);

  static const outsideBorderSide = BorderSide(
    color: lineColor,
    width: 1,
  );

  final double yMin;
  final double yMax;
  final double xMax;
  final List<double?> data;

  const Graph({
    Key? key,
    required this.yMin,
    required this.yMax,
    required this.xMax,
    required this.data,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LineChart(mainData())
        .width(xMax * 64)
        .padding(vertical: 8, horizontal: 16)
        .scrollable(scrollDirection: Axis.horizontal);
  }

  List<FlSpot> generateData() {
    final res = <FlSpot>[FlSpot.zero];

    for (var i = 0; i < data.length; i++) {
      final value = data[i];
      final key = i;

      if (value != null) {
        res.add(FlSpot(key + 1, value));
        continue;
      }

      if (key != data.length - 1) {
        res.addAll([FlSpot.nullSpot, FlSpot(key + 1, 0)]);
      }
    }

    return res;
  }

  LineChartData mainData() {
    return LineChartData(
      gridData: FlGridData(
        show: true,
        drawVerticalLine: false,
        horizontalInterval: 1,
        getDrawingHorizontalLine: (value) {
          final range = yMin.abs() + yMax.abs();
          final splitRange = range / 5;

          if (value == 0) {
            return FlLine(
              color: GicColors.black4,
              strokeWidth: 1.5,
            );
          }

          if (value % splitRange != 0) {
            return FlLine(color: Colors.transparent);
          }

          return FlLine(
            color: lineColor,
            strokeWidth: 1.5,
            dashArray: [8, 8],
          );
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            interval: 1,
            getTitlesWidget: bottomTitleWidgets,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 1,
            getTitlesWidget: leftTitleWidgets,
            reservedSize: 48,
          ),
        ),
      ),
      borderData: FlBorderData(
        show: true,
        border: const Border(bottom: outsideBorderSide),
      ),
      minX: 0,
      maxX: xMax + 1,
      minY: yMin,
      maxY: yMax,
      // rangeAnnotations: RangeAnnotations(verticalRangeAnnotations: [
      //   VerticalRangeAnnotation(x1: 0, x2: .9, color: Color(0x44FF6600)),
      //   VerticalRangeAnnotation(x1: 1, x2: 1.9, color: Color(0x44FF6600)),
      //   VerticalRangeAnnotation(x1: 2, x2: 2.9, color: Color(0x44FF6600)),
      // ]),
      lineBarsData: [
        LineChartBarData(
          spots: generateData(),
          isCurved: true,
          gradient: const LinearGradient(
            colors: [
              GicColors.orange3,
              GicColors.orange1,
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          barWidth: 4,
          isStrokeCapRound: false,
          dotData: FlDotData(show: true),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: gradientColors
                  .map((color) => color.withOpacity(0.3))
                  .toList(),
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
        ),
      ],
      lineTouchData: LineTouchData(
        touchTooltipData: LineTouchTooltipData(
          tooltipBgColor: GicColors.orange1,
          getTooltipItems: (List<LineBarSpot> touchedBarSpots) {
            return touchedBarSpots.map(
              (barSpot) {
                final flSpot = barSpot;
                return LineTooltipItem(
                  flSpot.y.toString(),
                  const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ).toList();
          },
        ),
      ),
    );
  }

  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Color(0xff68737d),
      fontWeight: FontWeight.bold,
      fontSize: 16,
    );

    if (value == 0 || xMax + 1 == value) {
      return const SizedBox();
    }

    // final remainder = value.toStringAsFixed(1).split('.')[1];
    // if (remainder != '5') {
    //   return Container();
    // }

    return Text(
      'S${value.round()}',
      style: style,
      textAlign: TextAlign.center,
    ).padding(top: 8);
  }

  Widget leftTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Color(0xff67727d),
      fontWeight: FontWeight.bold,
      fontSize: 12,
    );

    String text = '0';
    final range = yMin.abs() + yMax.abs();
    final splitRange = range / 5;

    if (value % splitRange != 0) {
      return const SizedBox();
    }

    text = value.round().toString();
    return Text('$text%', style: style, textAlign: TextAlign.left);
  }
}
