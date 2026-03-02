import 'package:flutter/material.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/forex_calendar/domain/entity/forex_calendar_entity.dart';
import 'package:jiffy/jiffy.dart';
import 'package:styled_widget/styled_widget.dart';

class CalendarItem extends StatelessWidget {
  final ForexCalendarEntity currItem;
  final bool isEven;

  const CalendarItem({
    required this.currItem,
    required this.isEven,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return buildBody();
  }

  Widget buildBody() {
    final textColor = currItem.isExpired ? GicColors.black3 : GicColors.black1;

    return Theme(
      // biar kecil
      data: Get.theme.copyWith(
        visualDensity: const VisualDensity(vertical: -4),
      ),
      child: ExpansionTile(
        textColor: textColor,
        backgroundColor: isEven ? GicColors.black5 : GicColors.white,
        collapsedBackgroundColor: isEven ? GicColors.black5 : GicColors.white,
        title: LayoutGrid(
          columnSizes: [60.h.px, 40.h.px, 1.fr],
          rowSizes: const [auto],
          children: [
            Text(
              Jiffy(currItem.date.toString()).format('hh.mm a'),
              style: GicTextStyle.label.copyWith(
                  color: currItem.eventNow ? GicColors.white : textColor),
            )
                .padding(all: 2)
                .backgroundColor(
                    currItem.eventNow ? GicColors.red : Colors.transparent)
                .center(),
            Text(
              currItem.country,
              style: GicTextStyle.label.copyWith(
                color: textColor,
              ),
            ).center(),
            Text(
              currItem.title,
              style: GicTextStyle.label.copyWith(color: textColor),
              overflow: TextOverflow.ellipsis,
            ).alignment(Alignment.centerLeft),
          ],
        ),
        children: [_expansionChild()],
      ),
    );
  }

  Widget _expansionChild() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Table(
          columnWidths: const <int, TableColumnWidth>{
            2: FixedColumnWidth(2),
            5: FixedColumnWidth(2),
          },
          children: [
            TableRow(
              children: [
                __textDefault(text: 'Actual'),
                __textDefault(
                    text: currItem.actual.isNotEmpty ? currItem.actual : "-"),
                const SizedBox(
                  height: 10,
                ).backgroundColor(GicColors.orange1),
                __textDefault(text: 'Forecast'),
                __textDefault(
                    text:
                        '${currItem.forecast.isNotEmpty ? currItem.forecast : 0} %'),
                const SizedBox(
                  height: 10,
                ).backgroundColor(GicColors.orange1),
                __textDefault(text: 'Previous'),
                __textDefault(text: '${currItem.previous} %'),
              ],
            ),
          ],
        ).padding(vertical: 5).backgroundColor(GicColors.deepOrange),
        __textDefault(text: currItem.comment).padding(all: 8)
      ],
    );
  }

  Widget __textDefault({required String text}) {
    return Text(
      text,
      textAlign: TextAlign.justify,
      style: GicTextStyle.caption2.copyWith(color: GicColors.black2),
    ).center();
  }
}
